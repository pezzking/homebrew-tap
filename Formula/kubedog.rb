# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.5/kubedog-0.20.5-macos-arm64.tar.gz"
      sha256 "80216f9f156cd20e02e492411383321d92139da8fde64c15ee8bae952f346658"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.5/kubedog-0.20.5-linux-amd64.tar.gz"
      sha256 "972541028c97ed29cf13b928da1ce71493d423e5395d030901136c9574aea7a8"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.20.5/kubedog-0.20.5-linux-arm64.tar.gz"
      sha256 "540d4e21ec571aba1cb1973b5b4fb55e2c0a99cfa8ac1f52441fa8afb0dbd318"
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
