
#
# AP_PROG_APXS
#
AC_DEFUN([AP_PROG_APXS],
[
	AC_ARG_VAR([APXS], [path to apache extension tool (apxs)])
	AC_ARG_WITH(
		[apxs],
		[AS_HELP_STRING([--with-apxs], [path to apache extension tool (apxs)])],
		[
			AC_MSG_CHECKING([for apxs])
			if test ! -x "$withval"
			then
				AC_MSG_RESULT([no ($withval is not executable)])
			else
				AC_MSG_RESULT([$withval])
				AC_SUBST([APXS], [$withval])
			fi
		],
		[AC_PATH_PROGS([APXS], [apxs apxs2])]
	)

	if test "x$APXS" = "x"
	then
		AC_MSG_ERROR([The apache extension tool (apxs) was not found in your PATH. You
		              might want to specify the correct path using `--with-apxs'.])
	fi
])

#
# AP_HTTPD_VERSION([VERSION_1[, VERSION_N]])
#
AC_DEFUN([AP_HTTPD_VERSION],
[
	AC_REQUIRE([AP_PROG_APXS])
	ap_httpd="`$APXS -q SBINDIR`/`$APXS -q TARGET`"
	ap_httpd_version="`$ap_httpd -v | grep 'version' | sed -e 's!.*/\(.*\)$!\1!'`"

	if test "x$1" != "x"
	then
		AC_MSG_CHECKING([for apache httpd version])
		AC_MSG_RESULT([$ap_httpd_version])
		for ap_param in m4_foreach_w([var], m4_quote($*), ['var' ])
		do
			ap_param_op="`echo $ap_param | sed -e 's/[[^!<>=]]*\([[!<>=]]*\).*/\1/'`"
			ap_param_ver="`echo $ap_param | sed -e 's/[[^[:digit:]]]*\([[[:digit:].]]*[[[:digit:]]]\).*/\1/'`"
			ap_param_ver_size="`echo $ap_param_ver | tr '.' ' ' | wc -w`"
			ap_cmp_ver="`echo $ap_httpd_version | cut -d. -f1-$ap_param_ver_size`"

			if expr $ap_cmp_ver ${ap_param_op:-'='} $ap_param_ver >/dev/null
			then
				ap_works="$ap_param"
				break
			fi
		done
		if test "x$ap_works" = "x"
		then
			AC_MSG_ERROR([apache version $1 is required])
		fi
	fi

	AC_SUBST([HTTPD_VERSION])
])

#
# AP_APACHE_MODULE([VERSION_1[, VERSION_N]])
#
AC_DEFUN([AP_APACHE_MODULE],
[
	AC_REQUIRE([AP_HTTPD_VERSION])

	AC_MSG_CHECKING([if module works with apache httpd version $ap_httpd_version])
	for ap_param in m4_foreach_w([var], m4_quote($*), ['var' ])
	do
		ap_param_op="`echo $ap_param | sed -e 's/[[^!<>=]]*\([[!<>=]]*\).*/\1/'`"
		ap_param_ver="`echo $ap_param | sed -e 's/[[^[:digit:]]]*\([[[:digit:].]]*[[[:digit:]]]\).*/\1/'`"
		ap_param_ver_size="`echo $ap_param_ver | tr '.' ' ' | wc -w`"
		ap_cmp_ver="`echo $ap_httpd_version | cut -d. -f1-$ap_param_ver_size`"

		if expr $ap_cmp_ver ${ap_param_op:-'='} $ap_param_ver >/dev/null
		then
			ap_mod_works="$ap_param"
			break
		fi
	done
	if test "x$ap_mod_works" = "x"
	then
		AC_MSG_RESULT([no])
		AC_MSG_ERROR([module only works with apache httpd version $*])
	else
		AC_MSG_RESULT([yes ($ap_mod_works)])
	fi

	AC_SUBST([AP_MOD_CFLAGS], ["`$APXS -q EXTRA_INCLUDES` `$APXS -q EXTRA_CPPFLAGS`"])
	AC_SUBST([AP_MOD_LDFLAGS], ["`$APXS -q LDFLAGS_SHLIB` `$APXS -q LIBS_SHLIB`"])
	AC_SUBST([AP_MOD_DIR], [`$APXS -q LIBEXECDIR`])
])
