# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.18.1/kubedog-0.18.1-macos-arm64.tar.gz"
      sha256 "a9d7d37b47b16579d8412336afc84924d6389395d467506332259482a768f1da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.18.1/kubedog-0.18.1-linux-amd64.tar.gz"
      sha256 "88c7605f4c9de235e888e209ce70bdfe6146ab5b0bf4122467ee32b902000e1a"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.18.1/kubedog-0.18.1-linux-arm64.tar.gz"
      sha256 "5df173e4e3c22b86233912e05d761a3e10eb81d38c5223ec056486be5e655df1"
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
