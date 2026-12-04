class Burnage < Formula
  desc "CLI for your burnage Claude Code usage proxy"
  homepage "https://github.com/ksc98/burnage"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/burnage-v0.2.0/burnage-macos-arm64.tar.gz"
      sha256 "a6ab1f8f768e052effa3af1fb5b4aab69b8bb347ec5aa2c5cde8fa281622fd00"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/burnage-v0.2.0/burnage-linux-x86_64.tar.gz"
      sha256 "05530b3a726631a8f26661233137d20959e773d4f2adcca26498e33002be4d2c"
    end
  end

  def install
    bin.install "burnage"
  end

  test do
    assert_match "burnage", shell_output("#{bin}/burnage --help")
  end
end
