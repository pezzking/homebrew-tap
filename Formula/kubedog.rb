# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.2/kubedog-0.20.2-macos-arm64.tar.gz"
      sha256 "4cdea4d6fca843f379804395156f95c6b917a27f17a38516fd06020b6eec1ce9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.2/kubedog-0.20.2-linux-amd64.tar.gz"
      sha256 "e234e540d1ea5ee750bb4435010bdcac3ed566ade6b6f41f3ed48e8321f1d512"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.2/kubedog-0.20.2-linux-arm64.tar.gz"
      sha256 "0ba51065593bbe982dd4a47f9f7a7ac2d9825134d64b0527de3485d1a278fe48"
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
