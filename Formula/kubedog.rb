# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.10.0/kubedog-0.10.0-macos-arm64.tar.gz"
      sha256 "91a2a27136508ac740103455f083b0a8de66cc4976ffd10cc572059297248cea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.10.0/kubedog-0.10.0-linux-amd64.tar.gz"
      sha256 "b4dd6ea2defc3261231bfa48988bff569d6e67598b21520d4b2dd5c6ac29e64d"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.10.0/kubedog-0.10.0-linux-arm64.tar.gz"
      sha256 "b07b6adc1c371a3d84e8632b2cf1201327683b2fa610abc67b7e2a41d14c6716"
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
