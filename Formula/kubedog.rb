# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/pezzking/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.22.0/kubedog-0.22.0-macos-arm64.tar.gz"
      sha256 "f32f7e0735fbcfc76b60bcaeffccfdad194b86a9f77e537374483f8fe9974dd5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pezzking/kubedog/releases/download/v0.22.0/kubedog-0.22.0-linux-amd64.tar.gz"
      sha256 "520471afa936020f45937507ab89e3390f2d5eb59db6f41792a0005c63c4d2a6"
    end
    on_arm do
      url "https://github.com/pezzking/kubedog/releases/download/v0.22.0/kubedog-0.22.0-linux-arm64.tar.gz"
      sha256 "1cdd66208240eb79a4a9f84650182326edef594291d5f7abf53e6fc7e58d83b1"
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
