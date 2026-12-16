cask "prisjam" do
  version "0.1.4"
  sha256 "a6cc55456f6ebe581694ac2034aab7b8a74c55ec5a3c5d4989e362253d65cb79"

  url "https://github.com/beyond009/prisjam/releases/download/v#{version}/Prisjam-macos-arm64.zip"
  name "Prisjam"
  desc "Practise along with songs split into stems, and with Guitar Pro tabs"
  homepage "https://prisjam.d0d0d9.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Prisjam.app"

  # Releases are not yet signed or notarized. Without this, macOS says the app "is damaged"
  # and won't open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Prisjam.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.prisjam.app",
    "~/Library/Caches/dev.prisjam.app",
    "~/Library/Caches/prisjam-app",
    "~/Library/Preferences/dev.prisjam.app.plist",
    "~/Library/Saved Application State/dev.prisjam.app.savedState",
    "~/Library/WebKit/dev.prisjam.app",
    "~/Library/WebKit/prisjam-app",
  ]

  caveats <<~EOS
    Prisjam is not yet signed or notarized by Apple. This cask removes the
    quarantine attribute from Prisjam.app after installing it so that it opens normally.

    Models are downloaded on first start. `brew uninstall --zap` also deletes them,
    with your songs, tabs and settings.
  EOS
end
