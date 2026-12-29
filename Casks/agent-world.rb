cask "agent-world" do
  version "0.0.2"
  name "Agent World"
  desc "Watch coding agents on floating project islands"
  homepage "https://playagentworld.com/"

  on_macos do
    sha256 "d3bd1fc9bc23a9cdbcc808a8b32081c57808e58bcc0ad34e9414da29422d6f11"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/AgentWorld.dmg"
    auto_updates true
    depends_on macos: :ventura

    app "Agent World.app"
  end

  on_linux do
    sha256 "c5708948df893c333160163de71a327b00d34f10453968dad8dd4fa0ca4cab18"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/agent-world-#{version}-linux-x64.zip"
    depends_on arch: :x86_64

    binary "agent-world/bin/agent-world-window"
    binary "agent-world/bin/agent-world"
  end
end
