class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.31"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.31/k9s-macos-arm64.tar.gz"
      sha256 "5d85493da76948224a4f23e6251b277c625c3f9c15acbccae32b2995be5ba33f"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.31/k9s-macos-x86_64.tar.gz"
      sha256 "4ede409c4a0b35b072c964ef8cd928c8c270c9fb318fa33081ecba254526eb27"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.31/k9s-linux-x86_64.tar.gz"
      sha256 "dcdfece6a6130c0707f4f92e54d0b55de2c7d2dda82a9bfede80f389ac03acff"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
