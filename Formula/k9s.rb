class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.11/k9s-macos-arm64.tar.gz"
      sha256 "3163d885515a2883c1ffb3739b7af24c8726fcfb157105627668e522051b6164"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.11/k9s-macos-x86_64.tar.gz"
      sha256 "dde8fb5f680da279c7001773dce7f11666825dee6ac771d342c960606d1e3351"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.11/k9s-linux-x86_64.tar.gz"
      sha256 "824278255f29af7e4eb10fa58399319d201c9a790cf07862878850b732326815"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
