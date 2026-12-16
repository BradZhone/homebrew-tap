cask "featherview" do
  version "1.0.3"
  sha256 "ecf2f7495d63a9669b8b953a31324647abd425d9dfebe007d313bbb85cb99b63"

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
