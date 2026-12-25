#
# MUST be written in ancient Make syntax for use on the 3b1.
#

include vars.mk

all default: modules bin
install-all: modules_install install

modules:
	make -C $(KSRC) M=$(CURDIR)/module

modules_install: modules
	make -C $(KSRC) M=$(CURDIR)/module modules_install

install:
	make -C tools install

lib:
	make -C tools lib

bin:
	make -C tools bin

clean:
	make -C tools clean
	rm -f module/*.o module/.??* module/modules.order module/sysv.mod \
        module/sysv.mod.c module/built-in.a module/sysv.ko module/*.symvers
