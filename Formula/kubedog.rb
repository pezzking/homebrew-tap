# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.21.0/kubedog-0.21.0-macos-arm64.tar.gz"
      sha256 "f50e3a9cd7499d2099203ee0da4a36353e7304df54524832f41356a702b43ffc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.21.0/kubedog-0.21.0-linux-amd64.tar.gz"
      sha256 "7e22620019950019e76acb819c965315b49b29323ce63be8afb9085ff0dde3f2"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.21.0/kubedog-0.21.0-linux-arm64.tar.gz"
      sha256 "7711f9142306a8880e21104898f7f9c513650aea98621443416b9483bf12be1a"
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
