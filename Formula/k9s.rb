class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.28"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.28/k9s-macos-arm64.tar.gz"
      sha256 "ffd188046594d4f006860fa05285aa23ed4433970a144b27d6142ec70c5dae4d"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.28/k9s-macos-x86_64.tar.gz"
      sha256 "fc81f4eb2b85f9ba80169f274fe1397d597dcc44c7e85bee446688d565ef78ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.28/k9s-linux-x86_64.tar.gz"
      sha256 "534aaaba5cf9c4f3883814e3793620e3ea4c9116f0ba8bd257cf63b54765e9fe"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
