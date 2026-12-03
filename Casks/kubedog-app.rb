# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.16.3"
  sha256 "9b7af0877e45ea9c4dec780836f19a4ac3d6cf59b2f731a3da0088ebcb69b9dd"

  url "https://github.com/pezzking/kubedog/releases/download/v0.16.3/kubedog-0.16.3-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
