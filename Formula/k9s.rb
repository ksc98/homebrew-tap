class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.15/k9s-macos-arm64.tar.gz"
      sha256 "f317444c36f685805bbc65ddafa9c56acedec944495d06493cb3c8f8d431ed19"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.15/k9s-macos-x86_64.tar.gz"
      sha256 "7cd1200b0f271c7038bc27382fccc214134d133f7f9e09ef6515c1634021a24d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.15/k9s-linux-x86_64.tar.gz"
      sha256 "27c60d385bb72c1fc05f5c9386a25721ec015f63f122044dc1763de83df2f655"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
