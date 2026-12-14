cask "featherview" do
  version "1.0.2"
  sha256 "15fea457d97777571a069e8c528e0e8c2b8175a85d427e777b86c5e64d7dbe46"

  url "https://github.com/BradZhone/FeatherView/releases/download/v#{version}/FeatherView-#{version}-macos-universal.zip"
  name "FeatherView"
  desc "Native workspace for reading, previewing and quick edits"
  homepage "https://bradzhone.com/en/p/featherview"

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
