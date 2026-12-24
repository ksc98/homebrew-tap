class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.26"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.26/k9s-macos-arm64.tar.gz"
      sha256 "13659054254a6d8c0ffe2633b43a5574d3a63b7e6313501345e60c71cd58918d"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.26/k9s-macos-x86_64.tar.gz"
      sha256 "db0d1a5d2492c812284b05f63d74cd842e3d38eea84dfafc40c81a70c01cfe7d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.26/k9s-linux-x86_64.tar.gz"
      sha256 "1101d012b39a0257946a5be17ee4a82520ba0e0164422ce2685ee60f221feb72"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
