cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.27"
  sha256 arm:   "82e7faa5e24d893dbe4bd972d087dbfe330dad644bedff5932fc809b42c45c9a",
         intel: "e3974780831b02ff7c8242605594a272337441843213cdb6211cecbd3b65d862"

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
