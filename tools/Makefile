include ../vars.mk

install: $(LIB) $(EXE)
	install -vDm755 $(S4LIB) $(DESTDIR)$(LIBDIR)/$(S4LIB).0.0.0
	ln -sf $(S4LIB).0.0.0 $(DESTDIR)$(LIBDIR)/$(S4LIB).0
	ln -sf $(S4LIB).0 $(DESTDIR)$(LIBDIR)/$(S4LIB)
	install -vDm755 $(EXE) -t $(DESTDIR)$(BINDIR)/
	install -vDm644 $(PUBHEADERS) -t $(DESTDIR)$(INCLUDEDIR)/

INC	= -I.

DEBUG   = -g -Wall -fPIC 
OPTIM   = -O
CFLAGS  = $(OPTIM) $(DEBUG) $(INC)
CC      = gcc -std=gnu17

PUBHEADERS = s4d.h s4fixed.h
S4LIB	= libs4.so

S4DATE 	 = s4date
S4DISK 	 = s4disk
S4DUMP 	 = s4dump
S4EXPORT = s4export
S4FSCK	 = s4fsck
S4FS	 = s4fs
S4IMPORT = s4import
S4MERGE  = s4merge
S4MKFS	 = s4mkfs
S4TEST	 = s4test
S4VOL 	 = s4vol

EXE	= $(S4DATE) $(S4DISK) $(S4DUMP) $(S4EXPORT) $(S4FS) $(S4FSCK)  \
	  $(S4IMPORT) $(S4MERGE) $(S4MKFS) $(S4TEST) $(S4VOL) 

LIBOPTS	= -L. -ls4

LIBOBJ	= s4d.o 

EXEOBJ	= s4date.o s4disk.o s4dump.o s4export.o s4fs.o s4fsck.o \
	  s4import.o s4merge.o s4mkfs.o s4test.o s4vol.o ismounted.o

OBJ	= $(LIBOBJ) $(EXEOBJ)

LIB	= $(S4LIB)

# special compile with FsTYPE definition
s4fsck.o: s4fsck.c
	    $(CC) $(CFLAGS) -c -DFsTYPE=2 $<

$(S4LIB):   $(LIBOBJ)
	    $(CC) -shared -o $(S4LIB) $(LIBOBJ)

$(S4DATE):  s4date.o $(LIB)
	    $(CC) s4date.o $(LIBOPTS) -o $@

$(S4DISK):  s4disk.o $(LIB)
	    $(CC) s4disk.o $(LIBOPTS) -o $@

$(S4DUMP):  s4dump.o $(LIB)
	    $(CC) s4dump.o $(LIBOPTS) -o $@

$(S4EXPORT):  s4export.o $(LIB)
	    $(CC) s4export.o $(LIBOPTS) -o $@

$(S4FS):    s4fs.o $(LIB)
	    $(CC) s4fs.o $(LIBOPTS) -o $@

$(S4FSCK):  s4fsck.o  ismounted.o $(LIB)
	    $(CC) s4fsck.o ismounted.o $(LIBOPTS) -o $@

$(S4IMPORT):  s4import.o $(LIB)
	    $(CC) s4import.o $(LIBOPTS) -o $@

$(S4MERGE): s4merge.o $(LIB)
	    $(CC) s4merge.o $(LIBOPTS) -o $@

$(S4MKFS):  s4mkfs.o $(LIB)
	    $(CC) s4mkfs.o $(LIBOPTS) -o $@

$(S4TEST):  s4test.o $(LIB)
	    $(CC) s4test.o $(LIBOPTS) -o $@

$(S4VOL):   s4vol.o $(LIB)
	    $(CC) s4vol.o $(LIBOPTS) -o $@

lib:	    $(LIB)

bin:	    $(EXE)

# everything depends on s4d.h
$(OBJ)	    : s4d.h

clean:
	rm -f *.o *.so* $(EXE)
