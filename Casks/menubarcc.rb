cask "menubarcc" do
  version "2.1.1"
  sha256 "9f3f7e156aa1ca60232378cbd847ee06f180d59d620bbf3c2aac3a1904d9b0f0"

  url "https://github.com/ksterx/MenubarCC/releases/download/v#{version}/MenubarCC-#{version}.dmg"
  name "MenubarCC"
  desc "Menu bar crab that shows the status of your Claude Code sessions"
  homepage "https://github.com/ksterx/MenubarCC"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "MenubarCC.app"

  zap trash: [
    "~/Library/Application Support/com.ksterx.MenubarCC",
    "~/Library/Caches/com.ksterx.MenubarCC",
  ]
end
