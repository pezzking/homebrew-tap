# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.26.0/kubedog-0.26.0-macos-arm64.tar.gz"
      sha256 "736d43e8d05ab6f022abf08ebc1252d89bc53cd496b565f38c9cbc9a81096b6c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.26.0/kubedog-0.26.0-linux-amd64.tar.gz"
      sha256 "ad060aa81bc0d80a385cf7746b6a3e9b4ac57550667ef0cbdbb5afd6d1228a09"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.26.0/kubedog-0.26.0-linux-arm64.tar.gz"
      sha256 "6cee6a7b338d1ced1cacc23994e4f1e54a3c714a03bdbc74b7299825324873ae"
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
