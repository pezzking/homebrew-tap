# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.20.0"
  sha256 "42bf13ca0d1539e3f724b53b6b182ec1d682dd7b2a3d6f70a97819ec0d050647"

  url "https://github.com/pezzking/kubedog/releases/download/v0.20.0/kubedog-0.20.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
