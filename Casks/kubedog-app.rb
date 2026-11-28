# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.10.0"
  sha256 "0e78560a30ab265c210eb0f303496b8e937c2544a962bbfe79bde196d2359965"

  url "https://github.com/pezzking/kubedog/releases/download/v0.10.0/kubedog-0.10.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
