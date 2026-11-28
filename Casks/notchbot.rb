# Template for the tap: Casks/notchbot.rb (the placeholders in quotes are filled in by release.yml).
cask "notchbot" do
  version "0.3.1"
  sha256 "4650ff1480d0b5a3cdb1c3e1eddc15bb24e7d980bc6240955dc307b5e3b25f45"

  url "https://github.com/jdalessandro/notchbot/releases/download/v#{version}/Notchbot-#{version}.dmg"
  name "NotchBot"
  desc "Unofficial notch companion for Claude Code: agent status, approvals and plan limits"
  homepage "https://github.com/jdalessandro/notchbot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Notchbot.app"

  # Hooks live in ~/.claude/settings.json; remove them first via Settings > Integration > Uninstall.
  zap trash: [
    "~/Library/Preferences/dev.notchbot.app.plist",
    "~/Library/Application Support/Notchbot",
    "~/Library/Caches/dev.notchbot.app",
  ]
end
