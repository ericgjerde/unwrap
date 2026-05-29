PREFIX ?= $(HOME)/.local
BINDIR  = $(PREFIX)/bin

DISTDIR   = unwrap-installer
DISTFILES = unwrap install.sh uninstall.sh README.md LICENSE

.PHONY: install uninstall test dist

install:
	@mkdir -p $(BINDIR)
	install -m 755 unwrap $(BINDIR)/unwrap
	@echo "installed unwrap to $(BINDIR)/unwrap"

uninstall:
	rm -f $(BINDIR)/unwrap
	@echo "removed $(BINDIR)/unwrap"

test:
	@printf 'hello\nworld\nfoo\n\nbar\nbaz\n' | ./unwrap

# Build a distributable installer zip. Unzips to a clean unwrap-installer/
# folder; run ./install.sh inside it.
dist:
	@rm -rf $(DISTDIR) dist
	@mkdir -p $(DISTDIR) dist
	@cp $(DISTFILES) $(DISTDIR)/
	@chmod 755 $(DISTDIR)/unwrap $(DISTDIR)/install.sh $(DISTDIR)/uninstall.sh
	zip -r dist/unwrap-installer.zip $(DISTDIR)
	@rm -rf $(DISTDIR)
	@echo "built dist/unwrap-installer.zip"
