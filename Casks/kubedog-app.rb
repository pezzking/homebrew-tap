# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.20.4"
  sha256 "96dc9884f6115c38228124a67685383e09b86cf8cecc70b090490121a8489efd"

  url "https://github.com/pezzking/kubedog/releases/download/v0.20.4/kubedog-0.20.4-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
