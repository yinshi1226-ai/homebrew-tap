cask "lidassistant" do
  version "1.6.0"
  sha256 "1a6af8f9e123d37ae6859d16d536a90ec619b1e40e032bdab328251939e8add4"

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
