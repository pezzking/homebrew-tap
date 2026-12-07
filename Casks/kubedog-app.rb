# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.17.0"
  sha256 "b87053e30b8a1230fbc2483738e1cf4e685cd7818c1943d2138af4f288f644ce"

  url "https://github.com/pezzking/kubedog/releases/download/v0.17.0/kubedog-0.17.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
