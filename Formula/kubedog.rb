# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.31.0/kubedog-0.31.0-macos-arm64.tar.gz"
      sha256 "2568c7b20ff5758a7304f97ee1d8b6056f8ca5fe04aac1bca033d7b6978cfcd6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.31.0/kubedog-0.31.0-linux-amd64.tar.gz"
      sha256 "95b49c052df7d3bd4770d9bda5235252cdf373002c15d759c908f475b42cdcc2"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.31.0/kubedog-0.31.0-linux-arm64.tar.gz"
      sha256 "e1df9f8f1844cf61a34fb4e623b23e7c5a67f94168006051a9ae4ff754579e08"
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
