class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.29"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.29/k9s-macos-arm64.tar.gz"
      sha256 "8d0151f0c5958b3ed0ac351acb0d35f6574b13c0476b385f65e0166953967390"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.29/k9s-macos-x86_64.tar.gz"
      sha256 "6061dc81ab19b008a48b6e0aeeeac838c66b1f61767a1ec5f8d4e0ed2ec83fd7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.29/k9s-linux-x86_64.tar.gz"
      sha256 "7d9acf0f34a25f67994863b9068f939ede7936262478a1bbbe72d7a6b8d2eade"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
