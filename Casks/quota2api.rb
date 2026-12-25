cask "quota2api" do
  arch arm: "arm64", intel: "x64"

  version "1.7.0-beta.2"
  sha256 arm:   "4fd7bcf2d28d0c24f50cecd55ad4c028fc086891f4ce9695aaab43ab7ee67776",
         intel: "9f43a230d136e3709520143c5150cc6fb37c568853a84a2af661bcb974883dac"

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
