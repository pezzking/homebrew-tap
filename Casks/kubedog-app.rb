# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.11.1"
  sha256 "535eea27b5dba37123919c0d5b955c1a24966c88260c999ada4644deafa36791"

  url "https://github.com/pezzking/kubedog/releases/download/v0.11.1/kubedog-0.11.1-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
