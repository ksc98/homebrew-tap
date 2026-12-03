class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.0/k9s-macos-arm64.tar.gz"
      sha256 "01abd9b4f2c0b6d18d15457465b359780c2a1a0d080e796924b43957d93b08d3"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.0/k9s-macos-x86_64.tar.gz"
      sha256 "13bab7941698955fec20901b9f939c9a1c81fd5d9b66bc5b5c0cd23c4f7334b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.0/k9s-linux-x86_64.tar.gz"
      sha256 "aea759461eb8fc282104ced67e814a9698acc4fb1949db69eae8165f0270d9cc"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
