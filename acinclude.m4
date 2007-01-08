AC_DEFUN([APACHE_MODULE],
[
AC_ARG_VAR([APXS], [path to apache extension tool (apxs)])
AC_ARG_WITH(
	[apxs],
	[AS_HELP_STRING([--with-apxs], [path to apache extension tool (apxs).])],
	[
		echo -n "checking for apxs... "
		if test ! -x "$with_apxs"
		then
			echo "no ($with_apxs is not executable)"
		else
			echo "$with_apxs"
			APXS="$with_apxs"
		fi
	],
	[AC_PATH_PROGS([APXS], [apxs apxs2])]
)

if test "x$APXS" = "x"; then
	AC_MSG_ERROR([The apache extension tool (apxs) was not found in your PATH. You
	             might want to specify the correct path using the `--with-apxs' switch.])
fi

AC_SUBST(APXS)
])
