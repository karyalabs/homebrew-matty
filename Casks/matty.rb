# Template for the Matty cask in the karyalabs/homebrew-matty tap (#203).
# scripts/homebrew-cask fills in 1.0.0 and f46fac164fa7b7c13675fcdcf29ce3065b469f0ba7b6f4a1511c024ed49a6fe1 from a release's
# SHA256SUMS; the release workflow opens the bump pull request on the tap.
cask "matty" do
  version "1.0.0"
  sha256 "f46fac164fa7b7c13675fcdcf29ce3065b469f0ba7b6f4a1511c024ed49a6fe1"

  url "https://github.com/karyalabs/matty/releases/download/v#{version}/Matty-#{version}.dmg"
  name "Matty"
  desc "Unofficial native desktop client for Mattermost"
  homepage "https://karyalabs.dev/matty/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The in-app updater is the one update path (PLAN §10), so brew leaves an
  # installed copy alone unless asked with --greedy.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Matty.app"

  zap trash: [
    "~/Library/Application Support/Matty",
    "~/Library/Caches/Matty",
    "~/Library/Logs/Matty",
    "~/Library/Preferences/dev.arya.matty.plist",
    "~/Library/Saved Application State/dev.arya.matty.savedState",
  ]
end
