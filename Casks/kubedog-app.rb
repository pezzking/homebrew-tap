# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.16.0"
  sha256 "9ddc38269a17bf3a824f26f1a034778c65005a968efb185848c6bcfb3c4f0499"

  url "https://github.com/pezzking/kubedog/releases/download/v0.16.0/kubedog-0.16.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
