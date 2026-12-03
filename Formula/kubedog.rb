# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.2/kubedog-0.16.2-macos-arm64.tar.gz"
      sha256 "23b03979579f5dd621ed784bfc9c1bccf36ecca1c6972ddc90ea2933e5434615"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.2/kubedog-0.16.2-linux-amd64.tar.gz"
      sha256 "c3b711ebec855b0ad541ac1c4a73002dd9036b3484326032b6da0603ab6c40ae"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.2/kubedog-0.16.2-linux-arm64.tar.gz"
      sha256 "69f458cdceab3fae3edef253f16122ab7cae59f3297dd3d03a550baaf2864a0f"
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
