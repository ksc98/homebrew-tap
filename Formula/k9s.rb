class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.7/k9s-macos-arm64.tar.gz"
      sha256 "a15a64424b6f3a5c80ef99142a424199c72a8c8b46f65e9f93d520a44f0cfae3"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.7/k9s-macos-x86_64.tar.gz"
      sha256 "6aa75dc270d40c317bbd1c011bdfac5111e6c89e6bd0272ecf3368c2b4b51afa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.7/k9s-linux-x86_64.tar.gz"
      sha256 "800feff8be1904ce3f552f0665ecaa7aa7134b81a3adcf1ddd6bc100129fdab4"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
