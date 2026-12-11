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

  # The app's CLI wrapper finds the app from its own path, so a symlink to it on PATH would
  # look for the app next to the symlink. A small shim calls the wrapper by its real path.
  app "PaperQuire.app"
  binary "#{staged_path}/paperquire-shim.sh", target: "paperquire"

  preflight_steps do
    write_file "paperquire-shim.sh",
               "#!/bin/sh\nexec '{{appdir}}/PaperQuire.app/Contents/Resources/bin/paperquire' \"$@\"\n",
               base: :staged_path
    set_permissions "paperquire-shim.sh", "755", base: :staged_path, recursive: false
  end

  zap trash: [
    "~/.paperquire",
    "~/Library/Application Support/PaperQuire",
    "~/Library/Caches/com.paperquire.app",
    "~/Library/Logs/PaperQuire",
    "~/Library/Preferences/com.paperquire.app.plist",
    "~/Library/Saved Application State/com.paperquire.app.savedState",
  ]
end
