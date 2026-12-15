cask "mopsy" do
  version "1.5.0"
  sha256 "466f680f10606aeefd0e6bf8cd2272372db7cb28b2e2142967ffabb918aaa1d0"

  url "https://github.com/BradZhone/mopsy/releases/download/v#{version}/Mopsy-#{version}.zip"
  name "Mopsy"
  desc "Menu bar resource steward: why your Mac is slow, leftover processes, AI tools"
  homepage "https://github.com/BradZhone/mopsy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Mopsy.app"
  binary "#{appdir}/Mopsy.app/Contents/Resources/mopsy"

  zap trash: [
    "~/Library/Application Support/Mopsy",
    "~/Library/LaunchAgents/io.github.bradzhone.mopsy.plist",
    "~/Library/Logs/Mopsy",
  ]

  caveats <<~EOS
    Mopsy is ad-hoc signed and not notarized by Apple. If macOS blocks the first launch,
    allow it in System Settings → Privacy & Security, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Mopsy.app"
  EOS
end
