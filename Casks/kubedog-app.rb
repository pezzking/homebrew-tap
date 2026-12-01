# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.13.0"
  sha256 "da40ae6591b7a1c2719f50ff26cab0922fd3874df9b3c713a1b46c869f3ce45a"

  url "https://github.com/pezzking/kubedog/releases/download/v0.13.0/kubedog-0.13.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
