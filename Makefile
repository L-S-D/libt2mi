# libt2mi - T2MI Decapsulation Library

CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2 -g -fPIC
LDFLAGS ?=

# Directories
SRCDIR = src
INCDIR = include
BUILDDIR = build

# Sources
LIB_SRCS = $(SRCDIR)/t2mi_decap.c
LIB_OBJS = $(patsubst $(SRCDIR)/%.c,$(BUILDDIR)/%.o,$(LIB_SRCS))

# Libraries
STATIC_LIB = $(BUILDDIR)/libt2mi.a
SHARED_LIB = $(BUILDDIR)/libt2mi.so

# Targets
.PHONY: all clean install

all: $(STATIC_LIB) $(SHARED_LIB)

$(BUILDDIR):
	mkdir -p $(BUILDDIR)

$(BUILDDIR)/%.o: $(SRCDIR)/%.c | $(BUILDDIR)
	$(CC) $(CFLAGS) -I$(INCDIR) -c -o $@ $<

$(STATIC_LIB): $(LIB_OBJS)
	ar rcs $@ $^

$(SHARED_LIB): $(LIB_OBJS)
	$(CC) -shared $(LDFLAGS) -o $@ $^

clean:
	rm -rf $(BUILDDIR)

# Install
PREFIX ?= /usr/local
install: all
	install -d $(DESTDIR)$(PREFIX)/lib
	install -d $(DESTDIR)$(PREFIX)/include
	install -m 644 $(STATIC_LIB) $(DESTDIR)$(PREFIX)/lib/
	install -m 755 $(SHARED_LIB) $(DESTDIR)$(PREFIX)/lib/
	install -m 644 $(INCDIR)/t2mi_decap.h $(DESTDIR)$(PREFIX)/include/
