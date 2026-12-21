cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.35"
  sha256 arm:   "4d3d711c2d541230f4e60dcf4557bb9acd3cf06ec9e56790e9efe3eafc0a6395",
         intel: "46f0aa0858afb14f7c03bc28a39f76c21aa54f59efe83337b7b58dfd4d3fdb54"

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
