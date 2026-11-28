# Template for the tap: Casks/notchbot.rb (the placeholders in quotes are filled in by release.yml).
cask "notchbot" do
  version "0.3.0"
  sha256 "44fbb7f3d969a610b945f9e960dfa19d15142523c70506f0d46a5c8ab762e2b1"

  url "https://github.com/jdalessandro/notchbot/releases/download/v#{version}/Notchbot-#{version}.dmg"
  name "NotchBot"
  desc "Unofficial notch companion for Claude Code: agent status, approvals and plan limits"
  homepage "https://github.com/jdalessandro/notchbot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Notchbot.app"

  # Hooks live in ~/.claude/settings.json; remove them first via Settings > Integration > Uninstall.
  zap trash: [
    "~/Library/Preferences/dev.notchbot.app.plist",
    "~/Library/Application Support/Notchbot",
    "~/Library/Caches/dev.notchbot.app",
  ]
end
