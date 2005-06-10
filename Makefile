# libcfileio: stdio's streams (fopen, fread, printf and the rest that use a
# FILE), a library programs link with libc: lib's Makefile.user links it
# (svn r731 moved them out of libc)
C_CODE = stdio.c
CLEAN = libcfileio.a

all: libcfileio.a

LIB_NAME = libcfileio

INSTALL_LIBS = libcfileio.a
# its declarations are lib's stdio.h
INSTALL_HEADERS =

CFLAGS += -I$(STAGING)/include

include $(BUILD_HELPERS)/Makefile.common
