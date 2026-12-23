# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.4/kubedog-0.20.4-macos-arm64.tar.gz"
      sha256 "a1a4d096fb0da54e95b6ccbba89f362ac47b4423c82b892bd161a1672b195546"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.4/kubedog-0.20.4-linux-amd64.tar.gz"
      sha256 "ba9b7d237fa90caff4af4df1a6e3ad3115fd1ac099d457a8fe4dd5d98bf2211d"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.4/kubedog-0.20.4-linux-arm64.tar.gz"
      sha256 "eaa8c0418bd743d2c9e7700b3c21d3107ec3f697a0661d7b6104fa93e5ca195c"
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
