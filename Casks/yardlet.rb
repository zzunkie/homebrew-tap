cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.28"
  sha256 arm:   "98c14287172c75de68e7a9fb5dbe24345df9abd7360306bf9309fde83bd1abda",
         intel: "29102d35b5cbb84c8919137d17c2a65a55dcf12f44cc47d4fa3a22c77e7e0384"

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
