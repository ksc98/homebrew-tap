class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.16/k9s-macos-arm64.tar.gz"
      sha256 "2b051ecb2b7fe3b3417e32f7e4a5341a559f6533aa279581f758be828b810bc7"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.16/k9s-macos-x86_64.tar.gz"
      sha256 "161c750a9421b163c4c3e27a3372d9b132ae51705895802bea1eb56f8b4cd08a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.16/k9s-linux-x86_64.tar.gz"
      sha256 "069486386fbb08f3a13360e83645c50be0de1539934ecc0ca98a6bcf0cdf917e"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
