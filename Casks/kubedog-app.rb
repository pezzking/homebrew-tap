# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.14.0"
  sha256 "59ff02c447d02b6b622c78937dede47207ef43e2be73a71433be22741f7e6a73"

  url "https://github.com/pezzking/kubedog/releases/download/v0.14.0/kubedog-0.14.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
