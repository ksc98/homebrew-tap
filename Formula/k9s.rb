class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.20"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.20/k9s-macos-arm64.tar.gz"
      sha256 "70dcf6d04f629843859c795ca10a5afe45d0975046a3d2dd37f42e2572b6e5f6"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.20/k9s-macos-x86_64.tar.gz"
      sha256 "d21a07bb23ab90b8f034be12ae896bdd79c22cc8fb1e0ae4591ba83116c8ef2f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.20/k9s-linux-x86_64.tar.gz"
      sha256 "fed510bd1bb97881c4481f1c8e06f8ebc4fdf5f08a31e642a104c5fc2d55b0a1"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
