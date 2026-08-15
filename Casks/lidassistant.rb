cask "lidassistant" do
  version "1.7.0"
  sha256 "1a8d2f14b2e0905a67eadbb8eea2f12e94ec867ae54c419c7283e867903d1a91"

  url "https://github.com/yinshi1226-ai/LidAssistant/releases/download/v#{version}/LidAssistant.zip"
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
