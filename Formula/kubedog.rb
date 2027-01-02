# Written by Kubedog's release script; changes made here by hand are lost with the next release.
class Kubedog < Formula
  desc "Fast desktop app for Kubernetes clusters"
  homepage "https://github.com/EagletLabs/kubedog"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.30.0/kubedog-0.30.0-macos-arm64.tar.gz"
      sha256 "553fc1f70072eb2ccf9719304a0f68bb635295f5b6a96080dc439f620561449e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.30.0/kubedog-0.30.0-linux-amd64.tar.gz"
      sha256 "614d116ffe3f29c00ebb6ea557b8d11677d64de9b95bc3bf6c1e8581cc14ee48"
    end
    on_arm do
      url "https://github.com/EagletLabs/kubedog/releases/download/v0.30.0/kubedog-0.30.0-linux-arm64.tar.gz"
      sha256 "0d7ad648fb14ae6b8af61412cfd220cb7562867985bf972fea206bbf3c2c9d36"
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
