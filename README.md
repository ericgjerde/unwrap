# unwrap

A tiny, zero-dependency Python script that unwraps soft line breaks from
terminal output into clean paragraphs — perfect for pasting Claude Code,
ChatGPT, or other wrapped terminal text into Slack, email, or docs without the
ugly mid-sentence line breaks.

It joins hard-wrapped lines back into flowing paragraphs while preserving blank
lines, bullet lists, and box-drawing tables.

## Quick install (macOS)

Download the installer, unzip, and run it:

```sh
curl -L -o unwrap-installer.zip \
  https://github.com/ericgjerde/unwrap/releases/latest/download/unwrap-installer.zip
unzip unwrap-installer.zip
cd unwrap-installer
./install.sh
source ~/.zshrc
```

The installer:

- copies `unwrap` to `~/.local/bin`
- ensures `~/.local/bin` is on your `PATH`
- adds the `qwe` clipboard alias to `~/.zshrc`

Re-running it is safe (idempotent), and `./uninstall.sh` reverses everything.

> Requires Python 3, which macOS provides through the Xcode command line tools.
> If `python3` is missing, run `xcode-select --install`.

## The `qwe` workflow

The whole reason this exists. Once installed:

1. Copy some messy, wrapped terminal text.
2. Run `qwe` in any terminal.
3. Paste — clean paragraphs.

`qwe` is just `pbpaste | unwrap | pbcopy`.

## Usage

```sh
# from stdin
echo "some wrapped
text with soft
line breaks" | unwrap

# from a file
unwrap notes.txt
```

## Manual install

If you'd rather skip the installer script:

```sh
git clone https://github.com/ericgjerde/unwrap.git
cd unwrap
make install            # copies unwrap to ~/.local/bin
```

Then add to your `~/.zshrc` yourself:

```sh
export PATH="$HOME/.local/bin:$PATH"
alias qwe='pbpaste | unwrap | pbcopy'
```

Uninstall with `make uninstall`.

## How it works

- Blank lines separate paragraphs and are preserved.
- Lines containing box-drawing characters (`│├┌└─` etc.) are kept verbatim, so
  tables don't get smooshed.
- Lines starting with `- ` begin a new bullet.
- Everything else is joined with a single space.

## License

MIT — see [LICENSE](LICENSE).
