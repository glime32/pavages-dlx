CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
DATADIR ?= $(PREFIX)/share

pavages: pavages.c
	$(CC) -std=c11 $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $<

install: pavages
	install -Dm755 pavages $(DESTDIR)$(BINDIR)/pavages
	install -Dm644 formes/coeur.txt $(DESTDIR)$(DATADIR)/pavages-dlx/formes/coeur.txt
	install -Dm644 README.md $(DESTDIR)$(DATADIR)/doc/pavages-dlx/README.md
	install -Dm644 LICENSE $(DESTDIR)$(DATADIR)/licenses/pavages-dlx/LICENSE

check: pavages
	bash tests.sh

clean:
	rm -f pavages pavages.exe

.PHONY: install check clean
