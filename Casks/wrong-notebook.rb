cask "wrong-notebook" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.26"
  sha256 arm:   "a14328e1689dfb764cd60d6dc46e0801be47450b87fddf9500d3cb5935817529",
         intel: "e3a03ba9fec2bac314fe4a6e8e59bfb3821f31ceac8219fa369fac38b7845394"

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
