class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.8/k9s-macos-arm64.tar.gz"
      sha256 "2c67508a386f8334d5e4080051866e83f476db51c59df14fe8906d374d71cf0d"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.8/k9s-macos-x86_64.tar.gz"
      sha256 "1caeacaed266abf5437024440512f08b12fd4740d86c1c46d067f192bbf44ed4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.8/k9s-linux-x86_64.tar.gz"
      sha256 "dc9e8370701c4c7a26625b9e37d01e63997aff12bce35f7871d6704e10b66046"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
