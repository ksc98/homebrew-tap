class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.23"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.23/k9s-macos-arm64.tar.gz"
      sha256 "e22b4750f0453fb09627e7461fb1acb42d9dabc57575d296549b0e6cb495654e"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.23/k9s-macos-x86_64.tar.gz"
      sha256 "0f428a5e92bdf99557578e253b4c0b5721d9db975aed1cddfc5065cf17cbdda9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.23/k9s-linux-x86_64.tar.gz"
      sha256 "464280bff3554d7943946ce43b4a88b31d5e1fbd60958e958e1346116cd27ac5"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
