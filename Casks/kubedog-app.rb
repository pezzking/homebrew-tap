# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.18.1"
  sha256 "9a6c5ab24320658540891b068849f4ec1053c5a14c735a56921ed90e2fe1e84b"

  url "https://github.com/pezzking/kubedog/releases/download/v0.18.1/kubedog-0.18.1-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
