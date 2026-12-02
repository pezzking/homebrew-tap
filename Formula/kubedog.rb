# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.15.0/kubedog-0.15.0-macos-arm64.tar.gz"
      sha256 "fbb78c02dd00ba22ce8b8301569e0c3396ffa7cded0ad3763920f092bc2787b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.15.0/kubedog-0.15.0-linux-amd64.tar.gz"
      sha256 "eb1a0a94ba560d47b945538662da1207ba365619c0c0b6ce2f944a87f394a2e9"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.15.0/kubedog-0.15.0-linux-arm64.tar.gz"
      sha256 "844b43d14d1178f2d1c42b4bc02af64b58f6d6b0e024fb02b2d758c89bcdcde1"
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
