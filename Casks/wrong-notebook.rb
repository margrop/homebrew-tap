cask "wrong-notebook" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.31"
  sha256 arm:   "5351723ec3d6e4070b3867838e473d71c9b7b204c64a49d8922b1e9524055fcd",
         intel: "42142889bbc8451719ed1a867620b199cc32b36c81ae95f7b57dd9e05e8888d9"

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
