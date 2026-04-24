PREFIX ?= $(HOME)/.local
BINDIR  = $(PREFIX)/bin

.PHONY: install uninstall test

install:
	@mkdir -p $(BINDIR)
	install -m 755 unwrap $(BINDIR)/unwrap
	@echo "installed unwrap to $(BINDIR)/unwrap"

uninstall:
	rm -f $(BINDIR)/unwrap
	@echo "removed $(BINDIR)/unwrap"

test:
	@printf 'hello\nworld\nfoo\n\nbar\nbaz\n' | ./unwrap
