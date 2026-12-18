# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.20.2"
  sha256 "c5a54f4104e1c94727cb8916d04ace25da9a1d6f3d1291c11993912e18612285"

  url "https://github.com/pezzking/kubedog/releases/download/v0.20.2/kubedog-0.20.2-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
