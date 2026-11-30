# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.12.0/kubedog-0.12.0-macos-arm64.tar.gz"
      sha256 "1905085e529385250cf200a434d4bb205b6d98c1fe1b32303804e396e8092c29"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.12.0/kubedog-0.12.0-linux-amd64.tar.gz"
      sha256 "3cc2e4fe35ad73f06e3573f22cb4b5f9c706d4f5d3f4b81fe9ca0f33a5b9e2b0"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.12.0/kubedog-0.12.0-linux-arm64.tar.gz"
      sha256 "713b00b698b86724cf8840c69f21df30915c17be18e3267a33d37c9c32adf5ca"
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
