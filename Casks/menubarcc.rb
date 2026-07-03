cask "menubarcc" do
  version "2.1.0"
  sha256 "0753de011f79fb6b9076ee7fe6e90e08353a59c2ee4121c48c39c9b6d6fecee0"

  url "https://github.com/ksterx/MenubarCC/releases/download/v#{version}/MenubarCC-#{version}.dmg"
  name "MenubarCC"
  desc "Menu bar crab that shows the status of your Claude Code sessions"
  homepage "https://github.com/ksterx/MenubarCC"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "MenubarCC.app"

  zap trash: [
    "~/Library/Application Support/com.ksterx.MenubarCC",
    "~/Library/Caches/com.ksterx.MenubarCC",
  ]
end
