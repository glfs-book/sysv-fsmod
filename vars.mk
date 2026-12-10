PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
LIBDIR ?= $(PREFIX)/lib
INCLUDEDIR ?= $(PREFIX)/include
KERNEL_UNAME ?= $(shell uname -r)
KSRC ?= /lib/modules/$(KERNEL_UNAME)/build
