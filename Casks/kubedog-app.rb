# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.31.0"
  sha256 "34db19d066081b8996d0b99739962c00e08e3bafb2e6cdf371d2ae42c5902aa7"

  url "https://github.com/EagletLabs/kubedog/releases/download/v#{version}/kubedog-#{version}-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
