class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.24"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.24/k9s-macos-arm64.tar.gz"
      sha256 "a738e1ad8c60ef12a8148de18ee9d52e438650027b31687f9641f78c630bd250"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.24/k9s-macos-x86_64.tar.gz"
      sha256 "76251dddbda91553755540f3d951b37ab74f8f4f4c9418e1a0653c036a7885cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.24/k9s-linux-x86_64.tar.gz"
      sha256 "7ed653a38120845f1ecdba418ae751ad51345d8a47f3780e69956ed60016ba8a"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
