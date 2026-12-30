# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.2/kubedog-0.26.2-macos-arm64.tar.gz"
      sha256 "67a69dcd3a4d7bd0110ff7b988df7485a7c1c1adc13056b09482bf54184d26d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.2/kubedog-0.26.2-linux-amd64.tar.gz"
      sha256 "705a13e44b223a81d5bb84055ff710ba2d260459fa9b0c473e7c9b520e76b7e9"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.26.2/kubedog-0.26.2-linux-arm64.tar.gz"
      sha256 "04b9a6033312ed350656dae63b12bc34511fb824652ec59ca9c3aef0551c9db2"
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
