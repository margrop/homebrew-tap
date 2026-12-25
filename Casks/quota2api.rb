cask "quota2api" do
  arch arm: "arm64", intel: "x64"

  version "1.6.2"
  sha256 arm:   "a179d260393db31802d49c9c973f794b320a5f2fcbf96133ad6f373ec76b31d6",
         intel: "7cc1bd68df6ac58dbcc5e13bb94fd8c905e883aeb437b8fe10ab39c900632bb9"

  url "https://github.com/margrop/Quota2API/releases/download/v#{version}/Quota2API-#{version}-mac-#{arch}.dmg"
  name "Quota2API"
  desc "Multi-platform AI service unified management tool and OpenAI-compatible API gateway"
  homepage "https://github.com/margrop/Quota2API"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Quota2API.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Quota2API.app"],
                   sudo: false
  end

  zap trash: [
    "~/.quota2api",
    "~/Library/Application Support/quota2api",
    "~/Library/Logs/Quota2API",
    "~/Library/Preferences/com.quota2api.manager.plist",
    "~/Library/Saved Application State/com.quota2api.manager.savedState",
  ]
end
