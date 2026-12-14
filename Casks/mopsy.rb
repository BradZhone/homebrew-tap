cask "mopsy" do
  version "0.9.0"
  sha256 "da951db20ded7197bc32eb65c4e56f28fa3ed1c2cdad5ef3a29a4f4e85a75bd1"

  url "https://github.com/BradZhone/mopsy/releases/download/v#{version}/Mopsy-#{version}.zip"
  name "Mopsy"
  desc "Menu bar resource steward: why your Mac is slow, leftover processes, AI tools"
  homepage "https://github.com/BradZhone/mopsy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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
