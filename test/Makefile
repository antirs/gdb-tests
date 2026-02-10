.PHONY: all


all: gdb.guile/*.exp

$(GDB_TESTSUITE)/Makefile:
	cd $(GDB_TESTSUITE); \
		./configure --build=$(GDB_TESTSUITE_BUILD)

$(GDB_TESTSUITE)/site.exp: $(GDB_TESTSUITE)/Makefile
	cd $(GDB_TESTSUITE); \
		make $(GDB_TESTSUITE)/site.exp

gdb.guile/*.exp: $(GDB_TESTSUITE)/site.exp
	runtest --status \
		GDB=$(GDB) GDB_TESTSUITE=$(GDB_TESTSUITE) $@
