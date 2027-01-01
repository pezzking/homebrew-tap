# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.28.0"
  sha256 "f1421bd8c2ea3105e100889254f42264bf4da1a0ff434d4167e1bbab2b3a00a7"

  url "https://github.com/EagletLabs/kubedog/releases/download/v#{version}/kubedog-#{version}-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
