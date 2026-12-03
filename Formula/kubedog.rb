# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.1/kubedog-0.16.1-macos-arm64.tar.gz"
      sha256 "683f7a2f25b7394bca8706c5c22310cacd9d5c9be9f346e79f999fe0979a69e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.1/kubedog-0.16.1-linux-amd64.tar.gz"
      sha256 "8cc8e2379400d786c607f1302a446ec69f51c367f1d64199e4670432335f756d"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.1/kubedog-0.16.1-linux-arm64.tar.gz"
      sha256 "eb4e4ea86bfea996a3a8d3978f48e6dbc9abb270e76befee1754c2924f219cba"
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
