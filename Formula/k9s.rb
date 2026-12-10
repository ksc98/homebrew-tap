class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.17"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.17/k9s-macos-arm64.tar.gz"
      sha256 "f8e757d20b469fe3a6cc7a41273e510e9916f94cae9e60e5a66509acc5c9da64"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.17/k9s-macos-x86_64.tar.gz"
      sha256 "0c895c91bf34a07e2440ee13f26f3dbf4243f90d1382ee6f5c3589f4440f0134"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.17/k9s-linux-x86_64.tar.gz"
      sha256 "4fe68994f13a929a1d66f3c05d26068981e3f7c03fad76d37f098f5f1fd3c9e4"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
