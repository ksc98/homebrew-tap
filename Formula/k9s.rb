class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.9/k9s-macos-arm64.tar.gz"
      sha256 "fc52d80b507ad94680cc887ae433aa523b80407966a61f38abccf6a5312a615c"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.9/k9s-macos-x86_64.tar.gz"
      sha256 "4ae8c9b4f9c487b83c68b2dc85e6c683a7ff14f73f960e5f390ddb4e4dd980de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.9/k9s-linux-x86_64.tar.gz"
      sha256 "57f282fa4f695161eac8ecba048d170d08c578a70658792a9ee4b24fdefa13e7"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
