cask "featherview" do
  version "1.0.1"
  sha256 "565b6b4cfa088c461e6c6a2495ed399828b7c5b67ce2e4304365435d380495a2"

  url "https://github.com/BradZhone/FeatherView/releases/download/v#{version}/FeatherView-#{version}-macos-universal.zip"
  name "FeatherView"
  desc "Native workspace for reading, previewing and quick edits"
  homepage "https://github.com/BradZhone/FeatherView"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "FeatherView.app"

  zap trash: [
    "~/Library/Application Support/Feather",
    "~/Library/Preferences/local.feather.editor.plist",
    "~/Library/Saved Application State/local.feather.editor.savedState",
  ]

  caveats <<~EOS
    FeatherView is ad-hoc signed and not notarized by Apple. If macOS blocks the first launch,
    allow it in System Settings → Privacy & Security, or run:
      xattr -dr com.apple.quarantine "#{appdir}/FeatherView.app"
  EOS
end
