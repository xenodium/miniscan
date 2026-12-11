PREFIX ?= /opt/homebrew
BINDIR = $(DESTDIR)$(PREFIX)/bin
SCRIPTS = miniscan
SHFMT = shfmt -i 2 -ci -bn

.PHONY: check lint format install uninstall link unlink

check: lint

# Google's style guide caps lines at 80 columns, exempting URLs.
lint:
	shellcheck $(SCRIPTS)
	$(SHFMT) -d $(SCRIPTS)
	@awk 'length > 80 && !/https?:\/\// { \
	  printf "%s:%d: over 80 columns\n", FILENAME, FNR; bad = 1 } \
	  END { exit bad }' $(SCRIPTS)

format:
	$(SHFMT) -w $(SCRIPTS)

# Copy miniscan into $(PREFIX)/bin.
install:
	install -d "$(BINDIR)"
	install -m 755 miniscan "$(BINDIR)/miniscan"

uninstall:
	rm -f "$(BINDIR)/miniscan"

# For development: symlink miniscan into $(PREFIX)/bin so edits are live.
link:
	install -d "$(BINDIR)"
	ln -sfn "$(CURDIR)/miniscan" "$(BINDIR)/miniscan"

unlink:
	@if [ -L "$(BINDIR)/miniscan" ]; then \
	  rm "$(BINDIR)/miniscan"; \
	elif [ -e "$(BINDIR)/miniscan" ]; then \
	  echo "$(BINDIR)/miniscan is not a symlink (use make uninstall)" >&2; \
	  exit 1; \
	fi
