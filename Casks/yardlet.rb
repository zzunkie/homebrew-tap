cask "yardlet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.23"
  sha256 arm:   "5019887dc7bd8c85dde710341c5370fafc4926be155d154ae75cf045c589287b",
         intel: "480c3b4d7e93f2115d070ca9d203a8db19dced4203be3e52085ab1efc1e29339"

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
