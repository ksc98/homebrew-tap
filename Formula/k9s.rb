class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.12/k9s-macos-arm64.tar.gz"
      sha256 "202266f098450c12bc08180f92bc2a93961e36a6713d615e61dacf3276d8a1d3"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.12/k9s-macos-x86_64.tar.gz"
      sha256 "1a6feca12dbd55a40fc556226387f0002d46a2c4db920de213b897072ef9ad50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.12/k9s-linux-x86_64.tar.gz"
      sha256 "3d4108922d8a641871430413fe42fbf1863d3d795ad6680b778f2ab9d44851a7"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
