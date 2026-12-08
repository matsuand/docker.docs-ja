##
## This is part of Japanese translation version for Docker's Documantation.
##

THISDIR = hack

bases = \
	flatten-and-resolve.js

include $(top_srcdir)/build-aux/common.mk
include $(top_srcdir)/build-aux/main.mk

copyfiles = \
	markdown-links.mjs            \
	moby-sync-release.sh          \
	sbx-release-notes.py          \
	sync-cli-docs.sh              \
	sync-governance-api.sh        \
	sync-kit-capabilities.py      \
	sync-sandboxes-docs.py        \
	test_sync_kit_capabilities.py \
	validate-whats-new.mjs        \
	vendor                        \
	vendor-trident.mjs            \
	verify-markdown.mjs

include $(top_srcdir)/build-aux/copy.mk

copydirs = \
	api-docs  \
	redesign  \
	releaser  \
	sandboxes \
	test

.PHONY: all _copydirs
all: _copydirs
_copydirs:
	@for d in $(copydirs); do \
	  if test ! -d $$d; then \
	    cp -pR $(absORIGDIR)/$(THISDIR)/$$d .; \
	  fi \
	done
