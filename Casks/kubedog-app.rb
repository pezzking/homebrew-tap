# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.26.1"
  sha256 "f27be786f0c13bb4377aaafabaf5ea59ad1e05e20a94afb201cd3bb8165c1a6f"

  url "https://github.com/EagletLabs/kubedog/releases/download/v#{version}/kubedog-#{version}-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
