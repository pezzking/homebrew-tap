# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.25.0/kubedog-0.25.0-macos-arm64.tar.gz"
      sha256 "cda03ed5fa931d59c2a6d78e19091a802ce0ba3e77eff5c1307fc920e26f4d4f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.25.0/kubedog-0.25.0-linux-amd64.tar.gz"
      sha256 "e0df21f67d8b010fa433c7c722e3b43ce5e03557f9627c1772b355ca132f08be"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.25.0/kubedog-0.25.0-linux-arm64.tar.gz"
      sha256 "4eefd04771279964567f50c37f949f289fbed6a3dff24e4341694fa41b97ee8b"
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
