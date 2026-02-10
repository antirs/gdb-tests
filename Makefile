CWD = $(realpath ./)

GDB := /usr/bin/gdb
GDB_TESTSUITE := $(CWD)/test/gdb-testsuite/gdb/testsuite

GDB_TESTSUITE_BUILD = x86_64-unknown-linux-gnu

.PHONY: test


test:
	$(MAKE) \
		GDB=$(GDB) \
		GDB_TESTSUITE=$(GDB_TESTSUITE) \
		GDB_TESTSUITE_BUILD=$(GDB_TESTSUITE_BUILD) \
		-C test
