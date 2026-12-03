# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.16.1"
  sha256 "ff5cdca97c2076a648b54783004bad649312abdec77d0c23dcad53f5c7f3be9c"

  url "https://github.com/pezzking/kubedog/releases/download/v0.16.1/kubedog-0.16.1-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
