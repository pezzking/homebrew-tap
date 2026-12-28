# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.25.1/kubedog-0.25.1-macos-arm64.tar.gz"
      sha256 "96fcc88aa601514401e541e2bb8a042496f719a1767b429efefee41c47f6a1df"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.25.1/kubedog-0.25.1-linux-amd64.tar.gz"
      sha256 "c892f74d5b166abc5748adbced99f96cb51ede92cb8db868ffe2cacefcd69c27"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.25.1/kubedog-0.25.1-linux-arm64.tar.gz"
      sha256 "d86b000948efb0e2f89e1cd4409faa1a6d2e6ce4d734d92c8ee58e3e40ef5713"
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
