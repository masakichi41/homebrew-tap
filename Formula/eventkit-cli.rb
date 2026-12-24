class EventkitCli < Formula
  desc "JSON-only CLI for Apple Reminders and Calendar, built for AI agents"
  homepage "https://github.com/masakichi41/eventkit-cli"
  url "https://github.com/masakichi41/eventkit-cli/releases/download/v0.3.0/eventkit-cli-0.3.0.zip"
  sha256 "adb14ea09937fd2a19d6def29657418a3a59ffee09d8c97279fad6233ae92b05"
  license "MIT"

  depends_on macos: :ventura

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    prefix.install "eventkit.app"
    bin.install_symlink prefix/"eventkit.app/Contents/MacOS/eventkit"
  end

  def caveats
    <<~S
      eventkit needs Calendars / Reminders access. macOS grants it to
      eventkit itself, so once is enough for every terminal and agent.
      Run these once from a terminal app to show the dialogs:
        eventkit calendar list
        eventkit reminder-list list
      If denied, enable eventkit in System Settings > Privacy & Security.
      Any process that can run eventkit can then use that access.

      To register the agent skill (pick one per agent):
        Claude Code:
          claude plugin marketplace add masakichi41/eventkit-cli
          claude plugin install eventkit-cli@eventkit-cli
        Other agents (including OpenClaw):
          npx skills add masakichi41/eventkit-cli
      See the README for details.
    S
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eventkit --version")
  end
end
