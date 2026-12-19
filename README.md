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
miniscan         # duplex, colour, 300dpi, saved to ~/Scans/
miniscan -O      # same, then open the PDF
miniscan -A      # don't add what it is to the name
```

Scans are timestamped (e.g. `2026-12-18 at 14.30.12.pdf`) and, when possible,
automatically named (e.g. `2026-12-18 at 14.30.12 - MomCorp invoice.pdf`) by
Apple Intelligence's on-device model via the `fm` offline command-line utility.
You'll need macOS 27 for that.

See `miniscan --help` for all options (output folder, file name, colour mode,
resolution, OCR language, single-sided, Tesseract OCR, and more).

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
