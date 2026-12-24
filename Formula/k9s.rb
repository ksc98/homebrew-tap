class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.30"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.30/k9s-macos-arm64.tar.gz"
      sha256 "259a311a3220fff25d28a6ba0f45e2f85bbccf3a48a56fc40c51444968d8c67e"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.30/k9s-macos-x86_64.tar.gz"
      sha256 "3a5b9d039f9d752bbe0c556f04780639fdd63d98257f1109b1db1374bfe590c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.30/k9s-linux-x86_64.tar.gz"
      sha256 "4d9004d0496cf418988f8c872719cdf25505fa0194f8daa405cb3b889d30a1bc"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
