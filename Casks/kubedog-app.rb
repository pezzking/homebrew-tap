# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.12.0"
  sha256 "0a27fd7ef15061bebe90865e42a2c7f48f5b8c7115df680916749b260718b657"

  url "https://github.com/pezzking/kubedog/releases/download/v0.12.0/kubedog-0.12.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
