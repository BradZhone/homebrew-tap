cask "featherview" do
  version "1.0.0"
  sha256 "0033cc4d90186f816f14985b8be105c4aa4278ed2750b8f06cf9c6062cef055b"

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
