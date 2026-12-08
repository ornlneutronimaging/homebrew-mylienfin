cask "mylienfin" do
  version "1.1.0"
  sha256 "3db7b1d9634f3d92f69261f5693e89daaa4084bc055e3d6ccf339f0c2fa36e3c"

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
