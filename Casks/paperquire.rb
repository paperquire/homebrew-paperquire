# Homebrew Cask for PaperQuire
# Repo: github.com/paperquire/homebrew-paperquire
#
# Users install via:
#   brew install --cask paperquire/paperquire/paperquire
#
# To update: bump `version`, update `sha256`, push to the tap repo.
# The CI publish script (homebrew/update-cask.sh) automates this on release.

cask "paperquire" do
  version "0.3.1"
  sha256 "0101f58d9cc617c4ffa434e736c3e0bcb396108ca3a2c7f543358257bb59545a"

  url "https://github.com/paperquire/releases/releases/download/v#{version}/PaperQuire-#{version}-arm64.dmg"
  name "PaperQuire"
  desc "Markdown to branded PDF — desktop app with CLI"
  homepage "https://paperquire.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "PaperQuire.app"
  binary "#{appdir}/PaperQuire.app/Contents/Resources/bin/paperquire"

  zap trash: [
    "~/.paperquire",
    "~/Library/Application Support/PaperQuire",
    "~/Library/Caches/com.paperquire.app",
    "~/Library/Logs/PaperQuire",
    "~/Library/Preferences/com.paperquire.app.plist",
    "~/Library/Saved Application State/com.paperquire.app.savedState",
  ]
end
