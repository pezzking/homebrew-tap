# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.24.1"
  sha256 "9ec648cf339a9c157be7e4d9dab1b1a9bc6f91d8d82b8ed12c550d3a374c8713"

  url "https://github.com/pezzking/kubedog/releases/download/v#{version}/kubedog-#{version}-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
