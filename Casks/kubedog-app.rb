# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.21.0"
  sha256 "886eb32e1c51efadfe7a150c59f54c4e15a39016c240ec35e8c9446fa8212e6f"

  url "https://github.com/pezzking/kubedog/releases/download/v0.21.0/kubedog-0.21.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
