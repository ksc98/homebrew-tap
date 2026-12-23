class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.25"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.25/k9s-macos-arm64.tar.gz"
      sha256 "9592d393ef9b2775c571bac6d2eff8fb0dfb3f308cc059dc0b4f4a0fad37f728"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.25/k9s-macos-x86_64.tar.gz"
      sha256 "4b05e0ff11c390984809e975afbaefffcadbca075509753ce29ba9fe75923d85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.25/k9s-linux-x86_64.tar.gz"
      sha256 "18f07e590be895d9c7a83c16144313dde1b7c3d7428c494ca3f90b68d66cef63"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
