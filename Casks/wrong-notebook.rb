cask "wrong-notebook" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.20"
  sha256 arm:   "3063859b83f89ddf56dd96e112cebf33945646fc8d1975441877ced3dcd3783b",
         intel: "c26f3272d622d65ea49d47d927a45f8f0c6d293c6dac449fbe253d6bd545b2cd"

  url "https://github.com/margrop/wrong-notebook/releases/download/v#{version}/WrongNotebook-Mac-#{version}-#{arch}.dmg",
      verified: "github.com/margrop/wrong-notebook/"
  name "WrongNotebook"
  desc "AI-powered wrong notebook for managing and practicing mistakes"
  homepage "https://www.ponynote.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "WrongNotebook.app"

  zap trash: [
    "~/Library/Application Support/WrongNotebook",
    "~/Library/Preferences/io.github.margrop.wrongnotebook.plist",
    "~/Library/Saved Application State/io.github.margrop.wrongnotebook.savedState",
  ]

  caveats <<~EOS
    WrongNotebook is currently ad-hoc signed without Apple notarization.
    If macOS blocks opening the app on first launch, install with:
      brew install --cask --no-quarantine margrop/tap/wrong-notebook
    Or remove the quarantine attribute after installation:
      xattr -cr /Applications/WrongNotebook.app
  EOS
end
