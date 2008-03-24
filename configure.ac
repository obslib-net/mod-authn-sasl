AC_PREREQ([2.53])

AC_INIT([mod_authn_sasl], [1.0.1], [heikoh@users.sf.net])
AC_CONFIG_SRCDIR([mod_authn_sasl.c])
AM_INIT_AUTOMAKE([foreign])
AC_CONFIG_HEADERS([config.h])

AC_DISABLE_STATIC

AC_PROG_CC_C99
AC_PROG_LIBTOOL

AP_APACHE_MODULE([>=2.2])

AX_LIB_CHECKS([sasl2], [sasl_checkpass], [sasl/sasl.h])

AC_CONFIG_FILES([Makefile doc/Makefile doc/css/Makefile doc/images/Makefile])
AC_OUTPUT
