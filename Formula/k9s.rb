class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.22"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.22/k9s-macos-arm64.tar.gz"
      sha256 "4fd8c5fcb4f1c455c0e791ce5ed6c87c3d35d107e9ba74e76dfcc3f23de8b1c8"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.22/k9s-macos-x86_64.tar.gz"
      sha256 "b305c54a395a743583c39c4b817beb742750d3953faf57d8315f08de10f544bf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.22/k9s-linux-x86_64.tar.gz"
      sha256 "c641732d5fff10722b5ab0e0a94df24fea6202af5cb5ed648d1b9b919c29fb44"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
