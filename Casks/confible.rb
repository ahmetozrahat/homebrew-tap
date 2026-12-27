cask "confible" do
  arch arm: "arm64", intel: "x64"

  version "2.12.1"
  sha256 arm:   "531336a56feca0149bd7fc1fe88a1da30543d4a8966a0faa9ea0ddb8b0837655",
         intel: "85bd8fe4e6c6839b0a43e5892bf7024e140f756d99f2b8bb285be3451fa00f85"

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
