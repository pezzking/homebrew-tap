# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.20.5"
  sha256 "001eace6394ef6aae849b88acc2c66ce1e8a9c842348cba491acb92bc9e1f806"

  url "https://github.com/pezzking/kubedog/releases/download/v0.20.5/kubedog-0.20.5-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
