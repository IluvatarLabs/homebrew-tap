cask "blinddrop" do
  version "0.7.0"
  sha256 "fc40cc57e530ae09c7b9781befd122485ee80a06e0eb1230ecb4b07c467db9b2"

  url "https://github.com/IluvatarLabs/blinddrop/releases/download/v#{version}/BlindDrop-darwin-arm64-#{version}.zip"
  name "BlindDrop"
  desc "Local encrypted vault letting coding agents use API keys without seeing them"
  homepage "https://github.com/IluvatarLabs/blinddrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "BlindDrop.app"

  # Intentionally no `zap` stanza: uninstalling must never delete the user's
  # encrypted vaults or configuration in ~/.config/blinddrop/.
end
