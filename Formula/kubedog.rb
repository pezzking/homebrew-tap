# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.1/kubedog-0.20.1-macos-arm64.tar.gz"
      sha256 "759cb1859018184ee84e134f4d45e619fb3be438b7d69ce3889054ff1a89ba74"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.1/kubedog-0.20.1-linux-amd64.tar.gz"
      sha256 "94c50c03fb5cbd5b73967b240661e5cdf0fdea8ea01870b31560a2dee38edd7d"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.1/kubedog-0.20.1-linux-arm64.tar.gz"
      sha256 "66bc94736a43536590a214791e1b5022ef092fb7db363da0b20b9ebe49ac9e9d"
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
