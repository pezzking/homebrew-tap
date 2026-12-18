# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.20.3"
  sha256 "25c34ff70d26ee4c61fc0ab57ba426be64ad8e4160a6098bf4306e2f99748a06"

  url "https://github.com/pezzking/kubedog/releases/download/v0.20.3/kubedog-0.20.3-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
