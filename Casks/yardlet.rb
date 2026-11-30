cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.22"
  sha256 arm:   "bf64671965577169c35d0761a9c13e5e7c0a1c4c01c10df10e4e6d99a8fcbc72",
         intel: "8a3ff47867557f24a5666a4a99949c753aca4a73df92c9490d0cd3a11af9d06a"

  url "https://dl.yardlet.app/homebrew/#{arch}/#{version}"
  name "Yardlet"
  desc "Lightweight, non-intrusive, yet versatile ADE for Claude Code and Codex"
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
