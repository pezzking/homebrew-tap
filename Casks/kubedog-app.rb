# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.19.0"
  sha256 "446bddcdd3c2a22d0b74aa3a94b7ef6efd2a2f5beb4c2be6fe052ad9e47cc5c4"

  url "https://github.com/pezzking/kubedog/releases/download/v0.19.0/kubedog-0.19.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
