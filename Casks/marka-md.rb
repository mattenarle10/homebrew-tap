cask "marka-md" do
  arch intel: "_intel"

  version "1.7.13"
  sha256 arm:   "14d9936441aed74d6948547fcf815b712259abf729687c7f35682584669b8c2b",
         intel: "9426c21fff1a2d377f78d7ee6e176ccc66655a2bedbb42f52b6929e939e2b54d"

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
