# BradZhone's Homebrew tap

```bash
brew tap bradzhone/tap
brew trust bradzhone/tap        # Homebrew 7 and later ask once before loading a third-party tap
brew install --cask featherview
```

| Cask | Description |
|---|---|
| [featherview](Casks/featherview.rb) | [FeatherView](https://github.com/BradZhone/FeatherView): a native macOS workspace for reading, previewing and quick edits |

FeatherView is ad-hoc signed and not notarized; the cask prints how to allow the first launch.
