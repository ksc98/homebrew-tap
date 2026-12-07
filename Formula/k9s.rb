class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.10/k9s-macos-arm64.tar.gz"
      sha256 "32264ef46ec15a46cca79602b204d00ffa8a4a9b3913a75b11690b9104fa000a"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.10/k9s-macos-x86_64.tar.gz"
      sha256 "99033e0f29518d1a6d8cd84cb2bfe8cfe24b60aab87ecd098842c136dc37bbea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.10/k9s-linux-x86_64.tar.gz"
      sha256 "cb04acfa4096369f2d52a0563c6ae4ec7ed7557cb043a37fa61f38b5c838aa61"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
