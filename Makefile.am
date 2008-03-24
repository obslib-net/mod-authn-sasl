ACLOCAL_AMFLAGS = -I m4

SUBDIRS = doc
EXTRA_DIST = LICENSE

moduledir = @AP_MOD_DIR@
module_LTLIBRARIES = mod_authn_sasl.la
mod_authn_sasl_la_LDFLAGS = -module -avoid-version @AP_MOD_LDFLAGS@ @SASL2_LDFLAGS@
mod_authn_sasl_la_CFLAGS = @AP_MOD_CFLAGS@ @SASL2_INCLUDES@
