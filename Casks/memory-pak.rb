cask "memory-pak" do
  version "0.3.0"
  sha256 "9f47e5dd77881ec8aaf0fc2bf719f5926bb1a8ca39db328db75582314149ed96"

  url "https://github.com/Aspenini/Memory-Pak/releases/download/v#{version}/Memory-Pak-v#{version}-macos-universal.dmg",
      verified: "github.com/Aspenini/Memory-Pak/"
  name "Memory Pak"
  desc "Track retro game and collectible collections"
  homepage "https://memory-pak.aspenini.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :catalina

  app "Memory Pak.app"

  zap trash: [
    "~/Library/Application Support/com.Aspenini.MemoryPak",
    "~/Library/Application Support/com.memorypak.memory_pak",
    "~/Library/Caches/com.Aspenini.MemoryPak",
    "~/Library/Preferences/com.Aspenini.MemoryPak.plist",
    "~/Library/Saved Application State/com.Aspenini.MemoryPak.savedState",
    "~/Library/WebKit/com.Aspenini.MemoryPak",
  ]

  caveats <<~EOS
    Memory Pak is currently ad-hoc signed rather than signed with an Apple
    Developer ID. macOS may require approval in System Settings > Privacy &
    Security before the first launch.
  EOS
end
