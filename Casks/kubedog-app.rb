# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.24.0"
  sha256 "4b1d8c80ad0b80ef2962605b005e459d61eb9e623ea8b080f35b4fa37bfca480"

  url "https://github.com/pezzking/kubedog/releases/download/v0.24.0/kubedog-0.24.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
