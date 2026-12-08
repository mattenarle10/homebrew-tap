cask "marka-md" do
  arch intel: "_intel"

  version "1.7.12"
  sha256 arm:   "e4a62105ee0f069c6cbb234ca5cfad00fb7ec2961642df003c5e34bfa46b5317",
         intel: "1d4aa9eb57f3df4d80f9b17c66db4224ba6bd5a8a30d569f17f463b606324c90"

  url "https://github.com/mattenarle10/markamd/releases/download/v#{version}/marka.md#{arch}.dmg",
      verified: "github.com/mattenarle10/markamd/"
  name "marka.md"
  desc "Local markdown editor for notes you share with AI"
  homepage "https://markamd.vercel.app/"

  livecheck do
    url "https://github.com/mattenarle10/markamd"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "marka.app"
  binary "#{appdir}/marka.app/Contents/Resources/cli/marka"

  zap trash: [
    "~/Library/Application Support/com.mattenarle.markamd",
    "~/Library/Caches/com.mattenarle.markamd",
    "~/Library/HTTPStorages/com.mattenarle.markamd",
    "~/Library/Preferences/com.mattenarle.markamd.plist",
    "~/Library/Saved Application State/com.mattenarle.markamd.savedState",
    "~/Library/WebKit/com.mattenarle.markamd",
  ]
end
