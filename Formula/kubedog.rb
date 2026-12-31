# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.27.0/kubedog-0.27.0-macos-arm64.tar.gz"
      sha256 "e7a3e85011cf298161bb0656fec829141c8516d1c70a0c1f59b91988638e5a4f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.27.0/kubedog-0.27.0-linux-amd64.tar.gz"
      sha256 "ac63fca08532806b526550c3b702ece834d2dc7542d60ac9395c03d836434492"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.27.0/kubedog-0.27.0-linux-arm64.tar.gz"
      sha256 "5c740de1173a27f4989ae80a5fbd915cbeed3e13af6f15dc5e0f4b7b001e70f1"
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
