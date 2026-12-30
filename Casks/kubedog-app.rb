# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.26.2"
  sha256 "8fd224c6a85e6af60449a1ce0f0c8ad8ac7eaf8e1aae6f596586430bbfb7fc15"

  url "https://github.com/EagletLabs/kubedog/releases/download/v#{version}/kubedog-#{version}-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
