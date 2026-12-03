cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.25"
  sha256 arm:   "d4e78609099ae24eb857936e3d2b49afbc7e46dc4fe5b00d7f410fa03f97097c",
         intel: "80a006558b25b8bf704c310ef13e0bbd8aa455517e37afb8f1594b8ec87784b0"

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
