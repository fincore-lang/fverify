FINC ?= $(shell if [ -x /home/rossen/dev/fincore-lang/fincore/bin/finc ]; then echo /home/rossen/dev/fincore-lang/fincore/bin/finc; else echo finc; fi)

.PHONY: all test test-host

all: test

test:
	$(FINC) test -v ./verify
	$(FINC) test -v ./highverify
	$(FINC) test -v ./highverify/words
	$(FINC) test -v ./highverify/ranges
	$(FINC) test -v ./highverify/places
	$(FINC) test -v ./highverify/unsafes
	$(FINC) test -v ./highverify/calls
	$(FINC) test -v ./highverify/plans

# The common test with SQLite and RV64 code is a separate module.
test-host:
	$(FINC) test -v ./host/common
