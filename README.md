# beyond009/tap

Homebrew casks for [Luce](https://github.com/beyond009/luce-player), a free, open-source video player for macOS.

```sh
brew install --cask beyond009/tap/luce
```

Update with `brew upgrade --cask luce`. Remove with `brew uninstall --cask luce`; add `--zap` to delete the library and settings as well.

Luce releases are not yet signed or notarized, so the official Homebrew cask repository does not accept them. The cask removes the quarantine attribute after installing, which is what the manual install instructions ask you to do with `xattr`.

The cask is updated by `scripts/release.sh` in the Luce repository when a release is published.
