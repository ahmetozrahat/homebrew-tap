cask "confible" do
  arch arm: "arm64", intel: "x64"

  version "2.13.0"
  sha256 arm:   "f2c2ba5a8fd4203f5c03f363322b15e686a88539e238a9851aa6b72cdf26536b",
         intel: "fdca24d0edb0fb097809cf7d0a15179eea0f6b648d120722f36247f318b4bb7c"

  url "https://github.com/ahmetozrahat/confible-releases/releases/download/v#{version}/Confible-#{version}-#{arch}.dmg"
  name "Confible"
  desc "Connection manager for SSH, SFTP, FTP, SQL, S3, Redis and RDP"
  homepage "https://confible.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Confible.app"

  # Only the shipped app's profile. `Confible Dev (…)` directories belong to a
  # source checkout, not to anything this cask installed.
  zap trash: [
    "~/Library/Application Support/Confible",
    "~/Library/Caches/com.confible.app",
    "~/Library/Preferences/com.confible.app.plist",
    "~/Library/Saved Application State/com.confible.app.savedState",
  ]
end
