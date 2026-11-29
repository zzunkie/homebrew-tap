cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.21"
  sha256 arm:   "5d7b1c4b3fc4912f56dd9e1b19feff5975ec4c8c0df64d7f0ac343d62b8b8f1f",
         intel: "ea817e5f8e287abb26a96d95356208226bbcb9af8f150f72c00a05d5e72221a2"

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
