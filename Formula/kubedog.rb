# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.14.0/kubedog-0.14.0-macos-arm64.tar.gz"
      sha256 "bdee127e0d9004895ba7c947d117efaad36f0eac041725d3d7a2812acd88c5e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.14.0/kubedog-0.14.0-linux-amd64.tar.gz"
      sha256 "1f3a0d03cf2ee4f796dca193df20c40bcc86c57e37acde8c62f2926ce1e6bd24"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.14.0/kubedog-0.14.0-linux-arm64.tar.gz"
      sha256 "90a39b94378026b9128ebfc1a7b0e52c13789a043bd7902c94c6d9c3c0c64ab8"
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
