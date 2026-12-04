class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.3/k9s-macos-arm64.tar.gz"
      sha256 "1f8002baa4406eaef44909bd1a52b493417bdc471ae234e79ad02fa2d65756af"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.3/k9s-macos-x86_64.tar.gz"
      sha256 "5d62d0ee641183d4a3c6649e2712c00547d2c98c45b16a1090fbe0c4abd61c84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.3/k9s-linux-x86_64.tar.gz"
      sha256 "bdd31545f5bd449f7c39bc71b9253b0b463d35059e989d8d17a54a58ded93e27"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
