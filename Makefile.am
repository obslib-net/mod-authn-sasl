ACLOCAL_AMFLAGS = -I m4

SUBDIRS = doc
EXTRA_DIST = LICENSE Changelog

moduledir = @AP_MOD_DIR@
module_LTLIBRARIES = mod_authn_sasl.la
mod_authn_sasl_la_LDFLAGS = -module @AP_MOD_LDFLAGS@ @SASL2_LDFLAGS@
mod_authn_sasl_la_CFLAGS = @AP_MOD_CFLAGS@
mod_authn_sasl_la_CPPFLAGS = @AP_MOD_CPPFLAGS@ @SASL2_CPPFLAGS@
mod_authn_sasl_la_LIBADD = @SASL2_LIBS@
