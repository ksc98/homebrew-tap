class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.1/k9s-macos-arm64.tar.gz"
      sha256 "6fa1828a7e92e416f1f4c38d975ee4350b61ef343e74a0791dfac418d36b34d9"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.1/k9s-macos-x86_64.tar.gz"
      sha256 "6bcd86f7dafc3d64e874e36057eaa890529ef219ca976c8a8654f696e256f04f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.1/k9s-linux-x86_64.tar.gz"
      sha256 "b2b52429786254f2a84dc3a3b3dbd694c6f0cb66c702eed37fb5a043e4a85f17"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
