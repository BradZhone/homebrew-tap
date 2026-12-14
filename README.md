# BradZhone's Homebrew tap

```bash
brew tap bradzhone/tap
brew trust bradzhone/tap        # Homebrew 7 and later ask once before loading a third-party tap
brew install --cask featherview
brew install --cask mopsy
```

| Cask | Description |
|---|---|
| [mopsy](Casks/mopsy.rb) | [Mopsy](https://github.com/BradZhone/mopsy): find out why your Mac is slow and sweep up what AI agents leave running |
| [featherview](Casks/featherview.rb) | [FeatherView](https://github.com/BradZhone/FeatherView): a native macOS workspace for reading, previewing and quick edits |

FeatherView and Mopsy are ad-hoc signed and not notarized; each cask prints how to allow the first launch.
