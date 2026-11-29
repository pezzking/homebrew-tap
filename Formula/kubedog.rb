# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.11.0/kubedog-0.11.0-macos-arm64.tar.gz"
      sha256 "97d31351ec034f54c3958adf1d8e85dd2250f903a0149303653e661765c8de2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.11.0/kubedog-0.11.0-linux-amd64.tar.gz"
      sha256 "6cb12bf551ed90d889a0d00f1a4163db032b38b51a34be03e537ee8278a04752"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.11.0/kubedog-0.11.0-linux-arm64.tar.gz"
      sha256 "7a695c5eeed222982ae554775d2eb29fc880d13ad199d8c0f7dce487f611bcdc"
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
