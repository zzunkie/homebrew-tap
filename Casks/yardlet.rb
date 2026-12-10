cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.29"
  sha256 arm:   "dfc68a9bf83906fafe48ed8cc5812cd451535874430be2e2daac25443f72f0bb",
         intel: "080e249c2f1ad9807535e24abc83630508352504e24de4c45a4c14074ee7672a"

  url "https://dl.yardlet.app/homebrew/#{arch}/#{version}"
  name "Yardlet"
  desc "Lightweight, non-intrusive, yet versatile ADE for Claude Code, Codex, and more"
  homepage "https://yardlet.app/"

  livecheck do
    url "https://yardlet.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Yardlet.app"

  zap trash: [
    "~/.yardlet",
    "~/Library/Application Support/Yardlet",
    "~/Library/Caches/com.zzunkie.yardlet",
    "~/Library/HTTPStorages/com.zzunkie.yardlet",
    "~/Library/Preferences/com.zzunkie.yardlet.plist",
    "~/Library/Saved Application State/com.zzunkie.yardlet.savedState",
  ]
end
