# IluvatarLabs Homebrew Tap

Official Homebrew tap for [BlindDrop](https://github.com/IluvatarLabs/blinddrop).

## Install

Requirements: macOS 13 (Ventura) or later on Apple silicon (`arm64`).

```sh
brew install --cask iluvatarlabs/tap/blinddrop
```

That one command trusts only this cask. Homebrew 6 and later load a cask from a non-official tap only after you trust it, so to tap first and install by the short name, trust the cask in between:

```sh
brew tap iluvatarlabs/tap
brew trust --cask iluvatarlabs/tap/blinddrop
brew install --cask blinddrop
```

The app is signed with Developer ID and notarized by Apple.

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
3. Validate locally before pushing (a push that changes `Casks/` also runs `.github/workflows/cask-check.yml`: audit, style, install, first open with Gatekeeper on, uninstall, on a GitHub-hosted Mac):

```sh
ruby -c Casks/blinddrop.rb
brew audit --cask iluvatarlabs/tap/blinddrop
```

## License

Apache-2.0 — see the [BlindDrop repository](https://github.com/IluvatarLabs/blinddrop).
