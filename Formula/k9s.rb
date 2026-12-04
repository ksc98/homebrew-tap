class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.2/k9s-macos-arm64.tar.gz"
      sha256 "5f73ba55a1b06621fe4fb5be1f8315ecead02c3b2e5e789774dcf37d30795cc8"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.2/k9s-macos-x86_64.tar.gz"
      sha256 "743bbf493d05df2929f204b1665822a616c3689f28b1739cefd66eca60bbe58c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.2/k9s-linux-x86_64.tar.gz"
      sha256 "aa0ec7f2265e1f0d3daefe23eab2228312167abb5bd3118962d5878259f3d7d8"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
