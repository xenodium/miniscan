# scan

Scan everything in a Fujitsu ScanSnap's document feeder into one cropped,
upright, searchable PDF, from the command line on macOS. It doesn't need
ScanSnap Home or anything else running in the background.

Only tested with the ScanSnap iX500 over USB.

## Setup

Requires [Homebrew](https://brew.sh). Then:

```sh
./scan --setup
```

This installs everything the script needs. Run it again any time to update.

Quit ScanSnap Home (and NAPS2) before scanning, as they can hold on to the
scanner.

## Usage

Load paper and run:

```sh
./scan       # duplex, colour, 300dpi, saved to ~/Scans/YYYY-MM-DD_HHMMSS.pdf
./scan -O    # same, then open the PDF
```

See `./scan --help` for all options (output folder, file name, colour mode,
resolution, OCR language, single-sided, Tesseract OCR, and more).
