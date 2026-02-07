CHICKEN_C = csc
CSC_FLAGS += -K prefix

prefix ?= /usr/local
exec_prefix ?= $(prefix)
bindir ?= $(exec_prefix)/bin

MODULES = coop coop-scripts
OBJ = $(MODULES:%=%.o)

all: coop

coop: main.o $(OBJ)
	$(CHICKEN_C) $(CSC_FLAGS) $^ -o $@

main.o: main.scm
	$(CHICKEN_C) $(CSC_FLAGS) $< -c -o $@

%.o: %.scm
	$(CHICKEN_C) $(CSC_FLAGS) $< -e -c -o $@

install: coop installdirs
	install -m 755 ./coop $(bindir)

installdirs:
	mkdir -pv $(bindir)

uninstall:
	rm -fv $(bindir)/coop

clean:
	rm -f $(OBJ) coop main.o

.PHONY: all install installdirs uninstall clean
