# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.3/kubedog-0.26.3-macos-arm64.tar.gz"
      sha256 "64a8615aee56301325f110968093a596eab16a4329494de55a206448cff38425"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.3/kubedog-0.26.3-linux-amd64.tar.gz"
      sha256 "895842d9a935e9f9503c45a9dd1bf41fb8ebb1812eccc51932e87b175649024f"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.3/kubedog-0.26.3-linux-arm64.tar.gz"
      sha256 "33800712c02d4d0d851e67fbf77cc1dc19534bf44f66983796d0ad4a324a57b3"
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
