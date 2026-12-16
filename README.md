# beyond009/tap

Homebrew casks for two free, open-source macOS apps:

- [Prisjam](https://github.com/beyond009/prisjam): practise along with songs split into stems, and with Guitar Pro tabs.
- [Luce](https://github.com/beyond009/luce-player): a video player.

```sh
brew install --cask beyond009/tap/prisjam
brew install --cask beyond009/tap/luce
```

Update with `brew upgrade --cask prisjam` (or `luce`). Remove with `brew uninstall --cask prisjam`; add `--zap` to delete the app's data and settings as well.

The releases are not yet signed or notarized, so the official Homebrew cask repository does not accept them. Each cask removes the quarantine attribute after installing, which is what the manual install instructions ask you to do with `xattr`.

The Luce cask is updated by `scripts/release.sh` in the Luce repository when a release is published; the Prisjam cask is updated with each Prisjam release.
