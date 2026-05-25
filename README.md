*Manage your Logitech wireless devices from the macOS terminal.*

[![release](https://img.shields.io/github/v/release/lintuxt/solcito?label=release&color=blue)](https://github.com/lintuxt/solcito/releases)
[![CI](https://github.com/lintuxt/solcito/actions/workflows/ci.yml/badge.svg)](https://github.com/lintuxt/solcito/actions/workflows/ci.yml)
[![license](https://img.shields.io/badge/license-GPL--2.0-blue)](https://github.com/lintuxt/solcito/blob/trunk/LICENSE)

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/lintuxt/solcito/trunk/install.sh | sh
```

Downloads the latest release for Apple Silicon, verifies its SHA-256 checksum, and installs to `~/.local/bin` (or `/usr/local/bin`).

## Quickstart

```sh
solcito                  # show your receiver and paired devices
solcito --pair           # add a new device
solcito --unpair <slot>  # remove a device
solcito --help           # full help
```

## Why it exists

Managing Logitech wireless devices on macOS — pairing, unpairing, checking battery — has historically required [Logi Options+](https://www.logitech.com/en-us/software/logi-options-plus.html), a multi-hundred-megabyte Electron application with a background daemon, login items, and a settings pane. That's a lot of resident infrastructure for what boils down to two or three operations you do twice a year.

solcito is the inverse: one static Swift binary, zero background processes, zero login items. You run it from your terminal when you actually need to pair a new mouse; the rest of the time it isn't running. It talks to the Logitech receiver directly over Apple's IOKit HID layer using the HID++ protocol — the same protocol Logi Options+ uses, just without the wrapping.

The trade-off is that solcito doesn't do everything Logi Options+ does. There's no per-app key remapping, no Flow cursor handoff between machines, no firmware upgrades, no on-screen battery widget. If you depend on those, keep Logi Options+ installed. solcito covers the "I bought a new mouse and want to pair it without installing 400 MB of Electron" workflow — pair, unpair, inspect what's connected and how much battery it has.

## Requirements

macOS 13 or later on Apple Silicon. No other dependencies.

## Build from source

Requires Xcode 16+ (Swift 6).

```sh
git clone https://github.com/lintuxt/solcito.git
cd solcito
swift build -c release
./.build/release/solcito --help
```

## Acknowledgements

The HID++ protocol encoding in `Sources/HIDPP/` is transliterated from [Solaar](https://github.com/pwr-Solaar/Solaar)'s Python implementation, which is why solcito is GPL-2.0 licensed.

## License

GPL-2.0 — see [LICENSE](https://github.com/lintuxt/solcito/blob/trunk/LICENSE).

## Sponsor

If solcito spared you from installing Logi Options+, [consider supporting future work](https://github.com/sponsors/lintuxt).
