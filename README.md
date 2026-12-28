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

The app is ad-hoc signed (no Apple Developer ID). Homebrew quarantines the download, so
macOS Gatekeeper asks once on first launch: click **Done**, then open
**System Settings → Privacy & Security → Open Anyway**. Or skip the dialog:

```bash
xattr -dr com.apple.quarantine "/Applications/StorageBar+.app"
```

Grant **Full Disk Access** (System Settings → Privacy & Security → Full Disk Access)
to measure Trash, `~/Library/Group Containers` and the container disk.
