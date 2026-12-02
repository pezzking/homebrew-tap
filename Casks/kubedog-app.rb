# Written by Kubedog's release script; changes made here by hand are lost with the next release.
cask "kubedog-app" do
  version "0.15.0"
  sha256 "1686992a4e801afabaef023d21466756c10cfd65fb4d9e71e624dc98e869fd3c"

  url "https://github.com/pezzking/kubedog/releases/download/v0.15.0/kubedog-0.15.0-macos-arm64.dmg"
  name "Kubedog"
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"

  depends_on arch: :arm64

  app "Kubedog.app"
end
