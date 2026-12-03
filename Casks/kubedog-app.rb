# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.16.2"
  sha256 "840718ef7722a6ce7ff27ff759f4f145ba50b48a37583c4062e78e013f9f7a94"

  url "https://github.com/pezzking/kubedog/releases/download/v0.16.2/kubedog-0.16.2-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
