cask "quota2api" do
  arch arm: "arm64", intel: "x64"

  version "1.6.3"
  sha256 arm:   "44055cc1bb6de98d457a8276286bb3781e1fe378c29d880919f1d4dc9e41e770",
         intel: "5b25b97ebfb698e496fc86176e78bfc7cb1a879ff0e156bccf056339ec2de97f"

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
