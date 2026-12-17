# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.20.1"
  sha256 "12433f7cbf12a4e2e4e8a2c2f77b38d8b87497252cf9ad89111a31bdd14d131e"

  url "https://github.com/pezzking/kubedog/releases/download/v0.20.1/kubedog-0.20.1-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
