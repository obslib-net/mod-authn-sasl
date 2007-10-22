AC_PREREQ([2.53])

AC_INIT([mod_authn_sasl], [0.1], [heikoh@users.sf.net])
AC_CONFIG_SRCDIR([mod_authn_sasl.c])
AM_INIT_AUTOMAKE([foreign])
AC_CONFIG_HEADERS([config.h])

AC_DISABLE_STATIC

AC_PROG_CC
AC_PROG_LIBTOOL

AP_APACHE_MODULE([>=2.2])

AC_CHECK_LIB([sasl2], [sasl_checkpass], , [AC_MSG_ERROR([libsasl2 is needed by this module])])
AC_CHECK_HEADER([sasl/sasl.h], , [AC_MSG_ERROR([libsasl2 header files needed to compile this module])])

AC_CONFIG_FILES([Makefile doc/Makefile doc/css/Makefile doc/images/Makefile])
AC_OUTPUT
