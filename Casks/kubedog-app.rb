# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.30.0"
  sha256 "05969b8369743998bb42100d3f8ef072b7095a244b0cd4596140f45a075f9b88"

  url "https://github.com/EagletLabs/kubedog/releases/download/v#{version}/kubedog-#{version}-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
