# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.11.1/kubedog-0.11.1-macos-arm64.tar.gz"
      sha256 "6b67195b895bf2427189ba6b459a8cbd32c63409261a69dfc4ff4261e5c3e176"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.11.1/kubedog-0.11.1-linux-amd64.tar.gz"
      sha256 "d900783ef7f688f56aa032801a138895377d91a9269e50a7d301d84f0103088a"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.11.1/kubedog-0.11.1-linux-arm64.tar.gz"
      sha256 "a51a1964637537274a98562b8579319c0a477b99a73f197576f60918e360a490"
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
