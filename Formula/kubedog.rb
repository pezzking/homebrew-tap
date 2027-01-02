# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.29.0/kubedog-0.29.0-macos-arm64.tar.gz"
      sha256 "41d2202c06d442c1e4e3b9f7e3521f3542b7e08d7291079860b21dae60594ab4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.29.0/kubedog-0.29.0-linux-amd64.tar.gz"
      sha256 "a5f82767e96b81b9701cae4b4e24a6ddee8580edd701a7266d37fdbb211687ff"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.29.0/kubedog-0.29.0-linux-arm64.tar.gz"
      sha256 "9e3f9004a1bd5e0632b1a57c480d4df57359070648d1841f642f26dc8fa95430"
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
