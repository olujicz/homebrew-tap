# Storm Tunnel Homebrew tap

Install [Storm Tunnel](https://storm-tunnel.app/?ref=homebrew), a native macOS menu-bar app for AWS Session Manager and SSH tunnels.

```sh
brew trust --cask olujicz/tap/storm-tunnel   # Homebrew 7 and later
brew install --cask olujicz/tap/storm-tunnel
```

Requires macOS 15 or later, on Apple silicon or Intel. One tunnel at a time is free without an account or card. See [pricing](https://storm-tunnel.app/pricing/?ref=homebrew) for optional Pro features.

AWS tunnels also need AWS CLI v2, the Session Manager plugin, and an authorized SSM-managed instance that can reach the destination. Follow the [setup guide](https://storm-tunnel.app/docs/getting-started/).

This tap distributes the published, signed app with a pinned SHA-256 checksum. The app has a built-in updater. To check explicitly for a Homebrew update:

```sh
brew update
brew upgrade --cask --greedy olujicz/tap/storm-tunnel
```

To uninstall the Homebrew-managed app:

```sh
brew uninstall --cask storm-tunnel
```

The cask has no data-removal hooks. Normal uninstall leaves saved settings and Keychain items in place. If you already installed the app manually, do not use `--force` to replace it without first checking your existing installation.

Report packaging problems in this repository's issues. For app help, see [Storm Tunnel support](https://storm-tunnel.app/contact/).

## OmniKeys

Also in this tap: [OmniKeys](https://github.com/olujicz/omnikeys), a floating cheat sheet for your OmniWM keyboard shortcuts. Requires macOS 14 or later.

```sh
brew trust --cask olujicz/tap/omnikeys   # Homebrew 7 and later
brew install --cask olujicz/tap/omnikeys
```

## mullion-helper

Also in this tap: [mullion-helper](https://github.com/olujicz/omniwm-mullion/tree/main/helper), the optional companion binary for the [Mullion](https://github.com/olujicz/omniwm-mullion) OmniWM style. It adds shortcut hints on Hyper hold and, with libimobiledevice, iPhone, iPad and Apple Watch batteries. Requires macOS 15 or later on Apple silicon.

```sh
brew trust --formula olujicz/tap/mullion-helper   # Homebrew 7 and later
brew install olujicz/tap/mullion-helper libimobiledevice
```

To update it after a `helper-v*` release, set `url` and `sha256` in `Formula/mullion-helper.rb` from the release's `.sha256` file.

## MacMix

Also in this tap: [MacMix](https://github.com/olujicz/macmix), a terminal audio mixer for macOS in the style of alsamixer. Requires macOS 15 or later on Apple silicon.

```sh
brew trust --formula olujicz/tap/macmix   # Homebrew 7 and later
brew install olujicz/tap/macmix
```

To update it after a release, set `url` and `sha256` in `Formula/macmix.rb` from the release's `.sha256` file.

## Maintaining the cask

After publishing an app release, package its signed app with its notarization ticket in a ZIP named `StormTunnel-VERSION-BUILD.zip`. Upload it to `updates.storm-tunnel.app` before updating the cask. Update `version` and `sha256` in `Casks/storm-tunnel.rb`. The version includes the marketing version and build number, matching the Sparkle appcast. Verify the public ZIP, cask metadata, livecheck, and installation before publishing a tap update. Keep the website's download instructions aligned.
