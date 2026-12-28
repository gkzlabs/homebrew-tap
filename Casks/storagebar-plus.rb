cask "storagebar-plus" do
  version "1.5"
  sha256 "81c0a73bda45b4eca6f22215cd6e3c8bcb7deca20e254e4e12d26b5601f54a3c"

  url "https://github.com/gkzlabs/storagebar-plus/releases/download/v#{version}/StorageBarPlus-v#{version}-arm64.dmg"
  name "StorageBar+"
  desc "Menu bar disk usage analyzer with reclaim actions and APFS coverage"
  homepage "https://github.com/gkzlabs/storagebar-plus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "StorageBar+.app"

  caveats <<~EOS
    StorageBar+ is ad-hoc signed (no Apple Developer ID). If macOS blocks the
    first launch, approve it in System Settings → Privacy & Security → Open Anyway,
    or run:
      xattr -dr com.apple.quarantine "#{appdir}/StorageBar+.app"

    Full Disk Access (System Settings → Privacy & Security → Full Disk Access) is
    needed to measure Trash, ~/Library/Group Containers and the container disk.
  EOS
end
