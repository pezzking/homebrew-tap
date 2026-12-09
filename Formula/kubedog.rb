# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.18.0/kubedog-0.18.0-macos-arm64.tar.gz"
      sha256 "ad1057580ee3545a7a7e848e42872af9b73e8cc94d2fa090f42d4b351ba44f11"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.18.0/kubedog-0.18.0-linux-amd64.tar.gz"
      sha256 "732190cf660c273fda3487fdb29a8efa30ac68f39973a536fc43557c731e23bb"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.18.0/kubedog-0.18.0-linux-arm64.tar.gz"
      sha256 "80dca685fbed77d3ab2237c4e498f33728f59a6d5cdbd5ec9299e080039a6ece"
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
