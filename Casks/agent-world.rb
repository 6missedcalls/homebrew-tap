cask "agent-world" do
  version "0.0.4"
  name "Agent World"
  desc "Watch coding agents on floating project islands"
  homepage "https://playagentworld.com/"

  on_macos do
    sha256 "b1b16bd665b65cfcc661acd09ff9660ed91bed7116861bab783b6d7c5f53185f"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/AgentWorld.dmg"
    auto_updates true
    depends_on macos: :ventura

    app "Agent World.app"
  end

  on_linux do
    sha256 "4a158b947a833e5342d014e826104001ad4215f39f392953491b945580561c4d"
    url "https://github.com/6missedcalls/agent-world/releases/download/v#{version}/agent-world-#{version}-linux-x64.zip"
    depends_on arch: :x86_64

    binary "agent-world/bin/agent-world-window"
    binary "agent-world/bin/agent-world"
  end
end
