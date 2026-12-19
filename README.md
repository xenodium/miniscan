# miniscan

Scan everything in a Fujitsu ScanSnap's document feeder into one cropped,
upright, searchable PDF, from the command line on macOS. It doesn't need
ScanSnap Home or anything else running in the background.

Only tested with the ScanSnap iX500 over USB.

## Install

```sh
make install   # copy miniscan into /opt/homebrew/bin
make link      # or symlink it instead, so edits to the repo are live
```

Use `PREFIX=...` to install elsewhere (e.g. `make install PREFIX=~/.local`).
`make uninstall` / `make unlink` remove it.

## Setup

Requires [Homebrew](https://brew.sh). Then:

```sh
miniscan --setup
```

This installs everything miniscan needs. Run it again any time to update.

Quit ScanSnap Home (and NAPS2) before scanning, as they can hold on to the
scanner.

## Usage

Load paper and run:

```sh
miniscan         # duplex, colour, 300dpi, saved to ~/Scans/YYYY-MM-DD_HHMMSS.pdf
miniscan -O      # same, then open the PDF
miniscan -A      # don't add what it is to the name (see below)
```

By default, the file name also says what the scan is, e.g.
`2026-12-18_143012 Acme Energy electricity bill.pdf`, and so does the PDF's
title. Apple Intelligence's on-device model suggests the description from the
scan's text, through macOS 27's `fm` command. Nothing leaves the Mac. `fm`
needs its terms accepted once, with `sudo fm license`. Without `fm` or Apple
Intelligence, scans just keep their timestamp name. `-A` or `SCAN_AUTO_NAME=0`
turns naming off, and `-a` makes it an error if naming can't run.

See `miniscan --help` for all options (output folder, file name, colour mode,
resolution, OCR language, single-sided, Tesseract OCR, and more).

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
