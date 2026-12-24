# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.22.0"
  sha256 "db1c0e4437dbb0d8a0f16809128a4f877b2f3b3eec2fd389b214bd0314299b0c"

  url "https://github.com/pezzking/kubedog/releases/download/v0.22.0/kubedog-0.22.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
