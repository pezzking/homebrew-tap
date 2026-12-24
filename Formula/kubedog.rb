# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.23.0/kubedog-0.23.0-macos-arm64.tar.gz"
      sha256 "42f0e5973089b7600994c9679dc3ec688547e39bc27cdf7e62659a669ac6a09f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.23.0/kubedog-0.23.0-linux-amd64.tar.gz"
      sha256 "98c1c4e1fb4583a388d7cccc4b85998b5acac4c88b1ba42c2b36dfbd640701a5"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.23.0/kubedog-0.23.0-linux-arm64.tar.gz"
      sha256 "ddbb1c6b5b959e4bfb180fb8b3302cd0b575b7889ca7796488f13e2ffb64b42b"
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
