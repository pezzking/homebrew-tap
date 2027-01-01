# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.28.0/kubedog-0.28.0-macos-arm64.tar.gz"
      sha256 "c1f71fa05bf17e72d857fa0b8615000ea03245971fc6c406560ff6f1712dff74"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.28.0/kubedog-0.28.0-linux-amd64.tar.gz"
      sha256 "a35edb45c603f23aee7418e1924aa59a04c32d7bee4a7869d7f3a2ae41320b0c"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.28.0/kubedog-0.28.0-linux-arm64.tar.gz"
      sha256 "0fdae858aa0efbe57706e013179fb461f49f5aa7c2c874a8e4bd0ca1fb041745"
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
