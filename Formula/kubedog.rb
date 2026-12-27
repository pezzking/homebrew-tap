# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.2/kubedog-0.24.2-macos-arm64.tar.gz"
      sha256 "cdac25a09144283458329f6ddac93789fa6a73304db7c44089c21d31dd3ffbad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.2/kubedog-0.24.2-linux-amd64.tar.gz"
      sha256 "fcf8c6a3558697a16ea4b29c7b8fb3e764770bef5c5d3c474a221e552acfb2d0"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.2/kubedog-0.24.2-linux-arm64.tar.gz"
      sha256 "874593a822b6f16b3d469ca27bf44a7fc4674cde0f3e20860c1137d051c7c682"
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
