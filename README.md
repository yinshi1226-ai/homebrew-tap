# yinshi1226-ai/homebrew-tap

Homebrew tap for [LidAssistant](https://github.com/yinshi1226-ai/LidAssistant)（盒盖助手）— a macOS menu-bar app that decides whether your Mac sleeps when the lid closes, with AI-task awareness.

## Install

```sh
brew install --cask yinshi1226-ai/tap/lidassistant
```

Then run the one-time grant (installs the scoped `pmset disablesleep 0/1` sudoers rule, the crash watchdog and login-at-startup):

```sh
/Applications/盒盖助手.app/Contents/Resources/grant.sh
```

## Update

```sh
brew update
brew upgrade --cask lidassistant
```

## How the cask is published

1. Tag a new version in the [main repo](https://github.com/yinshi1226-ai/LidAssistant) (`git tag vX.Y.Z && git push origin vX.Y.Z`);
2. The [Release workflow](https://github.com/yinshi1226-ai/LidAssistant/actions) builds and uploads `LidAssistant.zip` + `SHA256SUMS`;
3. Bump `Casks/lidassistant.rb` with the new version and sha256.

See [SECURITY.md](https://github.com/yinshi1226-ai/LidAssistant/blob/main/SECURITY.md) for the security model (zero telemetry, least privilege).
