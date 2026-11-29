# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.10.1/kubedog-0.10.1-macos-arm64.tar.gz"
      sha256 "fc7d803c10ac724e744a498b1de57c8782f551ed3b8bb600933353e07b008056"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.10.1/kubedog-0.10.1-linux-amd64.tar.gz"
      sha256 "2063334ed535d31d3878fd0c5bdf1ee3169b6a39da11b6698893b3fa86c4a636"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.10.1/kubedog-0.10.1-linux-arm64.tar.gz"
      sha256 "a509b888fddb19f5722a4725845e5cc8913f44d618bd68e542f1ee73212a9d29"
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
