cask "agent-world" do
  version "0.0.3"
  name "Agent World"
  desc "Watch coding agents on floating project islands"
  homepage "https://playagentworld.com/"

  on_macos do
    sha256 "4a919550a68adef730e29f75f77d912ba24124fb95017de920f238437bf397fe"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/AgentWorld.dmg"
    auto_updates true
    depends_on macos: :ventura

    app "Agent World.app"
  end

  on_linux do
    sha256 "522491b1bf4b59aa8d56864c1f18a23d36a86445b5767503f7ed1dcbaaddf2f1"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/agent-world-#{version}-linux-x64.zip"
    depends_on arch: :x86_64

    binary "agent-world/bin/agent-world-window"
    binary "agent-world/bin/agent-world"
  end
end
