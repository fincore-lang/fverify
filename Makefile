FINC ?= $(shell if [ -x /home/rossen/dev/fincore-lang/fincore/bin/finc ]; then echo /home/rossen/dev/fincore-lang/fincore/bin/finc; else echo finc; fi)

.PHONY: all test

all: test

test:
	$(FINC) test -v ./verify
