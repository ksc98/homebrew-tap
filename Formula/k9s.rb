class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.27"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.27/k9s-macos-arm64.tar.gz"
      sha256 "f11aff1f3cf064bb2c7247e44879fc8bb304420945201b105df8193932a34ad1"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.27/k9s-macos-x86_64.tar.gz"
      sha256 "49e41085d034a2a5559dcdaf900d8173fc9c875566bcc1cd2146558608d7681c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.27/k9s-linux-x86_64.tar.gz"
      sha256 "991afb361adf917bf4175914a3911c7a1bf697d96d8889339727144c6e854747"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
