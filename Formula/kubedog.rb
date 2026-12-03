# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.3/kubedog-0.16.3-macos-arm64.tar.gz"
      sha256 "25e2bb514e7d6ba5a1a951fb49a8f9cd37e3cec3d7a48ec0622ad9fac4998841"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.3/kubedog-0.16.3-linux-amd64.tar.gz"
      sha256 "c1c03600faa5ad2cf5c2635dc04f1157302d8fbedcdfdca4f0ec16e374f850ef"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.3/kubedog-0.16.3-linux-arm64.tar.gz"
      sha256 "02a34ae2c6f92b2d137bd9fa80cda2d9cc3254d5fe3c29a48e49a518567b3710"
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
