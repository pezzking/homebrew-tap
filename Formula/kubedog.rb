# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.1/kubedog-0.24.1-macos-arm64.tar.gz"
      sha256 "46385edfe1c26ef1988cba2968a4726c1ff9e8c6f4c037fbbf87b05cc8ab8418"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.1/kubedog-0.24.1-linux-amd64.tar.gz"
      sha256 "11a88f6f6c62d4f865137b4754f8fb714e8d5bebcc9f865dbb0ef5129aa3897d"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.24.1/kubedog-0.24.1-linux-arm64.tar.gz"
      sha256 "392427dba3ee8267a5ce2a781010c9bbeddeac0ce1727139dd63f4150508f4ae"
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
