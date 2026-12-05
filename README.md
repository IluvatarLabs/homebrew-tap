# IluvatarLabs Homebrew Tap

Official Homebrew tap for [BlindDrop](https://github.com/IluvatarLabs/blinddrop).

## Install

Requirements: macOS 13 (Ventura) or later on Apple silicon (`arm64`).

```sh
brew install --cask iluvatarlabs/tap/blinddrop
```

Or tap first and install:

```sh
brew tap iluvatarlabs/tap
brew install --cask blinddrop
```

## Upgrade

From 0.7.0, BlindDrop checks for a newer release inside the app and offers **Restart** to install it (`auto_updates true`). To upgrade through Homebrew instead:

```sh
brew upgrade --cask blinddrop
```

## Uninstall

```sh
brew uninstall --cask blinddrop
```

Uninstalling removes `BlindDrop.app` only. This cask intentionally omits a `zap` stanza so Homebrew never deletes your encrypted vaults or configuration in `~/.config/blinddrop/`. Remove any installed agent integrations from **Settings → Sessions → Remove** inside BlindDrop before uninstalling.

## Updating the cask for a new release

1. Publish the signed, notarized `BlindDrop-darwin-arm64-<version>.zip` asset on [GitHub Releases](https://github.com/IluvatarLabs/blinddrop/releases).
2. Replace `version` and `sha256` in `Casks/blinddrop.rb` with the release version (without leading `v`) and SHA-256 checksum from `SHA256SUMS.txt`.
3. Validate locally before pushing:

```sh
ruby -c Casks/blinddrop.rb
brew audit --cask iluvatarlabs/tap/blinddrop
```

## License

Apache-2.0 — see the [BlindDrop repository](https://github.com/IluvatarLabs/blinddrop).
