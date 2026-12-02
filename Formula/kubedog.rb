# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.0/kubedog-0.16.0-macos-arm64.tar.gz"
      sha256 "1e1b192e7d6728903be5aa728ba9622ced378cf9e325574995229f1e9a4ed24d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.0/kubedog-0.16.0-linux-amd64.tar.gz"
      sha256 "fe4130b7e07fb12230a2958169d768bd800f3bdc6d401615ca768dfa64fb10ed"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.16.0/kubedog-0.16.0-linux-arm64.tar.gz"
      sha256 "4ef9c73c0acd96068edbfeb14afb4a6c8ddfc0d29c149a626fb4bfb74ff83ddb"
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
