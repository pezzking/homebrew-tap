# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.0/kubedog-0.24.0-macos-arm64.tar.gz"
      sha256 "7f4ddfe4b5db6078a8b017a18a6f2c467a158583fb32aeb82cf4eda2a8246f00"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.0/kubedog-0.24.0-linux-amd64.tar.gz"
      sha256 "96fe1a4122c9dd931e73221340f71500a0a8d1ce135533b2867498ea3031ad4f"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.0/kubedog-0.24.0-linux-arm64.tar.gz"
      sha256 "38b59d8624cee89ef769f76765e4916ecfcbc2d40b07bdc2a486ec30cb5c1a0e"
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
