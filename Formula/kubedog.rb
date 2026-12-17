# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.0/kubedog-0.20.0-macos-arm64.tar.gz"
      sha256 "8b2e2e20a3cf3ccf781a3f904f8d46ed8cd9c69163945b1768aa79479613a0cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.0/kubedog-0.20.0-linux-amd64.tar.gz"
      sha256 "7f4a24be8594f28c28d05c8884e1cba77c6b523bab40d1b3c72c050a28618ce5"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.0/kubedog-0.20.0-linux-arm64.tar.gz"
      sha256 "f3c58540ad9dbc82e420ff8557e4de882811513163d9fdcbc312b528e9fe3303"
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
