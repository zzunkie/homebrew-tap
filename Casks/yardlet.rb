cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.34"
  sha256 arm:   "f6611e54743e7e04696ed4e63768b2e2da2413a58d89bbf80dff32b2e50ec4b1",
         intel: "81a02264ad64344b1ca3d5c0e95bea1384f27242dee4ace016d91fd8fa918a7a"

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
