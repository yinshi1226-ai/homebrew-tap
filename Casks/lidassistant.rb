cask "lidassistant" do
  version "1.6.0"
  sha256 "3c880671b2e23738333aa90539a9ec208618ca628026a2ea8a91f246268ae316"

  url "https://github.com/yinshi1226-ai/LidAssistant/releases/download/v#{version}/%E7%9B%92%E7%9B%96%E5%8A%A9%E6%89%8B.app.zip"
  name "LidAssistant"
  name "盒盖助手"
  desc "macOS menu-bar app: control lid-close sleep with AI-task awareness (pmset disablesleep)"
  homepage "https://github.com/yinshi1226-ai/LidAssistant"

  depends_on macos: ">= :ventura"

  app "盒盖助手.app"

  caveats <<~EOS
    After installation, run the one-time grant for passwordless pmset (disablesleep 0/1),
    crash watchdog and login-at-startup:

      /Applications/盒盖助手.app/Contents/Resources/grant.sh
  EOS
end
