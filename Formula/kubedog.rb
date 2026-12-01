# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.13.0/kubedog-0.13.0-macos-arm64.tar.gz"
      sha256 "c0d93e21a32f145e2b5925bd28384893e24a3e58767204da2704c587b32512d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.13.0/kubedog-0.13.0-linux-amd64.tar.gz"
      sha256 "243e963543e1f6d893b2b5c1a6371d622bfcedf636e1f6f86ad5f87f3f78acdc"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.13.0/kubedog-0.13.0-linux-arm64.tar.gz"
      sha256 "f146a0a7b75f920305942e0f54fc5be3109794cc1434c78f257742677649eefc"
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
