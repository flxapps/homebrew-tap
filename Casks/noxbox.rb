cask "noxbox" do
  version "0.9.1"
  sha256 "c16de1c2d53c316e62574ff89b4072e1467cf1604a035d6301be03975d8b8530"

  url "https://flx.es/noxbox/Noxbox-#{version}.dmg"
  name "Noxbox"
  desc "Photo library in storage you own, encrypted on the device"
  homepage "https://flx.es/noxbox/"

  # The download page links the newest DMG by its versioned name.
  livecheck do
    url :homepage
    regex(/href=.*?Noxbox[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :ventura

  app "Noxbox.app"

  # The sandbox keeps everything in the container: the encrypted index, the
  # caches, the watched folder bookmarks and the preferences. The library itself
  # is in the user's own storage and is not touched. Keychain items (bucket
  # credentials, the master key) stay until removed in the app or in Keychain Access.
  zap trash: [
    "~/Library/Application Scripts/com.flxapps.noxbox",
    "~/Library/Containers/com.flxapps.noxbox",
    "~/Library/Saved Application State/com.flxapps.noxbox.savedState",
  ]
end
