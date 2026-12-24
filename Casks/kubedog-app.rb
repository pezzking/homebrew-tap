# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.23.0"
  sha256 "4e41c107ac35b8c56210063a70916fc64c61b68e69446b8caea895970865f652"

  url "https://github.com/pezzking/kubedog/releases/download/v0.23.0/kubedog-0.23.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
