# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.10.1"
  sha256 "4bd24722da3abc71cf169a44a2781c4712b789e770cd6dffb3d3c3563e68be4e"

  url "https://github.com/pezzking/kubedog/releases/download/v0.10.1/kubedog-0.10.1-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
