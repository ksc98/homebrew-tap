class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.18/k9s-macos-arm64.tar.gz"
      sha256 "3fe30edf23560eaae0b82dfcc0ec92690569e6d7dd6cc4585d98460971d2bae9"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.18/k9s-macos-x86_64.tar.gz"
      sha256 "0a24eba560b7a98d4892b44b2ce749658e76d96f4bc6fd819134dc0408c73a2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.18/k9s-linux-x86_64.tar.gz"
      sha256 "80697c04f58432f1841ba911354ccfdfbdebbcfe693417f93c7b792cb99f26cb"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
