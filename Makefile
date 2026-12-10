#
# MUST be written in ancient Make syntax for use on the 3b1.
#

include vars.mk

all default: modules bin lib

modules:
	make -C /lib/modules/$(KERNEL_UNAME)/build M=$(CURDIR)/module

modules_install: modules
	make -C /lib/modules/$(KERNEL_UNAME)/build M=$(CURDIR)/module modules_install

install:
	make -C tools install

lib:
	make -C tools lib

bin:
	make -C tools bin

clean:
	make -C tools clean
	rm -f module/*.o module/*.cmd module/.module-common.o \
        module/modules.order module/sysv.mod module/sysv.mod.c \
        module/built-in.a module/sysv.ko
