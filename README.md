# GKzLabs Homebrew tap

Homebrew casks for [GKzLabs](https://github.com/gkzlabs) macOS apps.

## StorageBar+

Menu bar disk usage analyzer with reclaim actions and APFS coverage — [source](https://github.com/gkzlabs/storagebar-plus).

```bash
brew install --cask gkzlabs/tap/storagebar-plus
```

Upgrade / uninstall:

```bash
brew upgrade --cask storagebar-plus
brew uninstall --cask storagebar-plus
```

Requires macOS 15 (Sequoia) or newer on Apple Silicon (arm64).

The app is ad-hoc signed (no Apple Developer ID). If macOS blocks the first launch,
approve it in **System Settings → Privacy & Security**, or run:

```bash
xattr -dr com.apple.quarantine "/Applications/StorageBar+.app"
```

Grant **Full Disk Access** (System Settings → Privacy & Security → Full Disk Access)
to measure Trash, `~/Library/Group Containers` and the container disk.
