# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.11.0"
  sha256 "f780550c623af9c161959bd0eefd913f5fb456da7615a04a443d3302c23402d3"

  url "https://github.com/pezzking/kubedog/releases/download/v0.11.0/kubedog-0.11.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
