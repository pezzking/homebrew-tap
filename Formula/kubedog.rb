# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.3/kubedog-0.20.3-macos-arm64.tar.gz"
      sha256 "de6fda969835d7c844e4a5c5dbbfd705b6e75a5806a6b97106f852e1c4b20c6a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.3/kubedog-0.20.3-linux-amd64.tar.gz"
      sha256 "ecfa8f70bc67ac28dc5e5d94d2722b4fb278ea7dc6a2c8aa26927ab8160db394"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.3/kubedog-0.20.3-linux-arm64.tar.gz"
      sha256 "0f71bf99a8371435b17a3377819700487ca7886a0d022d109fe3acde34d996e4"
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
