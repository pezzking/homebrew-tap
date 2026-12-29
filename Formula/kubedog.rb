# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.1/kubedog-0.26.1-macos-arm64.tar.gz"
      sha256 "f0a8c16ed944a106dcf2805c093cd47d59d7915f142baf91f0978ac283703537"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.1/kubedog-0.26.1-linux-amd64.tar.gz"
      sha256 "ca7087ce168d174e08a33b421ac9b374fcec2588bf2a9280c7d2dff2e11d6d23"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.1/kubedog-0.26.1-linux-arm64.tar.gz"
      sha256 "1cc3ff52f4d9edc7ce41234b5d2bc457d5723d1a607a3b58dd5e43ac2afcce60"
    end
  end

  def install
    bin.install "kubedog"
    doc.install "THIRD-PARTY.md", "THIRD-PARTY-LIBRARIES.txt", "licenses"
  end

  def caveats
    <<~EOS
      Kubedog uses your own kubectl. If you don't have it yet:
        brew install kubernetes-cli
      Start it with: kubedog
    EOS
  end

  test do
    assert_equal "kubedog #{version}", shell_output("#{bin}/kubedog --version").strip
  end
end
