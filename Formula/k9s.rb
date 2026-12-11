class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.21"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.21/k9s-macos-arm64.tar.gz"
      sha256 "3e3c7d317d0e3c2fcb73008aaa50fa123d8a098b26ca8ab5f4485a8482429d79"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.21/k9s-macos-x86_64.tar.gz"
      sha256 "3bfd76274a1af6f33dc80d680d8c9bceb98ae065bd31b1ffdb632cc141aa64d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.21/k9s-linux-x86_64.tar.gz"
      sha256 "caa82205ab3416172915d031eab4a9ef6190d4cc9ad0b57c4f35d600304d2252"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
