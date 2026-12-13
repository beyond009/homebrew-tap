cask "luce" do
  version "0.1.9"
  sha256 "61afb5f0c75e6d5b05492527cf7994b09b37df8408f9f6358dcd1c2c6a42ca4e"

  url "https://github.com/beyond009/luce-player/releases/download/v#{version}/Luce-#{version}.dmg"
  name "Luce"
  name "Luce Player"
  desc "Video player with system-rendered HDR and Dolby Vision, MKV included"
  homepage "https://luce.d0d0d9.org/"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Luce.app"

  # Releases are not yet signed or notarized. Without this, macOS blocks the first launch
  # and asks for "Open Anyway" in System Settings.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Luce.app"]
  end

  zap trash: [
    "~/Library/Application Support/Luce",
    "~/Library/Caches/io.github.d0d0d9.Luce",
    "~/Library/HTTPStorages/io.github.d0d0d9.Luce",
    "~/Library/Preferences/io.github.d0d0d9.Luce.plist",
    "~/Library/Saved Application State/io.github.d0d0d9.Luce.savedState",
  ]

  caveats <<~EOS
    Luce is not yet signed or notarized by Apple. This cask removes the
    quarantine attribute from Luce.app after installing it so that it opens normally.
  EOS
end
