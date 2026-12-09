# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.18.0"
  sha256 "e017e8350bc72c7c9ebb62b5b45b53b6b0223e409adf26c67abf7926301b8be7"

  url "https://github.com/pezzking/kubedog/releases/download/v0.18.0/kubedog-0.18.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
