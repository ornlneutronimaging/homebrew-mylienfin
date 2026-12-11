cask "mylienfin" do
  version "1.1.1"
  sha256 "11002ff65069e6a76dafec4a231ae6372227deac13c33dd89104262d6cd589fe"

  url "https://github.com/ornlneutronimaging/homebrew-mylienfin/releases/download/v#{version}/MyLienFin-#{version}.zip"
  name "MyLienFin"
  desc "Independent Mac client for ThinLinc servers"
  homepage "https://github.com/ornlneutronimaging/homebrew-mylienfin"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "MyLienFin.app"

  # The app is not notarised, so remove the quarantine attribute that would
  # otherwise make Gatekeeper refuse to open it; other attributes stay.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MyLienFin.app"]
  end

  zap trash: [
    "~/Library/Application Support/MyLienFin",
    "~/Library/Caches/app.mylienfin.client",
    "~/Library/Preferences/app.mylienfin.client.plist",
    "~/Library/Saved Application State/app.mylienfin.client.savedState",
  ]
end
