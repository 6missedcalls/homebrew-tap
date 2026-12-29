cask "agent-world" do
  version "0.0.1"
  name "Agent World"
  desc "Watch coding agents on floating project islands"
  homepage "https://playagentworld.com/"

  on_macos do
    sha256 "9dddd22220a2da528c776b8fe7d7c79667391c2e7ba3f9c4ed4ace9d1392c326"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/AgentWorld.dmg"
    auto_updates true
    depends_on macos: :ventura

    app "Agent World.app"
  end

  on_linux do
    sha256 "3275b5be18c8820d8b140b1ecc921a48d5d4d11d90c40d278dba8cc9d8d833f5"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/agent-world-#{version}-linux-x64.zip"
    depends_on arch: :x86_64

    binary "agent-world/bin/agent-world-window"
    binary "agent-world/bin/agent-world"
  end
end
