# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.17.0/kubedog-0.17.0-macos-arm64.tar.gz"
      sha256 "1e9c252d4828eb256211b6d4b0f62b3e2bd688806443fc2f89292c4b31bd2b3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.17.0/kubedog-0.17.0-linux-amd64.tar.gz"
      sha256 "35c4693ac5fae21924b87727e24f5e471e58ee9fa0ba016f54c031cf87928b23"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.17.0/kubedog-0.17.0-linux-arm64.tar.gz"
      sha256 "8fee4b297aacafb579ca74785921f39ef76553941d969cffc60e9d525a4e2574"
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
