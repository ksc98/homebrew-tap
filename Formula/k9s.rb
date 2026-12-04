class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.6/k9s-macos-arm64.tar.gz"
      sha256 "3e63d32cf5f641225846e3aff13df05c01f23550a7da159fe6d31b0741f89e5b"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.6/k9s-macos-x86_64.tar.gz"
      sha256 "d2811c7f047fe9620d8704a218a7e2cbca80df1c44a5d0f60b5d6bd849bacd6a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.6/k9s-linux-x86_64.tar.gz"
      sha256 "8ccf2f746cf1e1880a0f093c451b6c741b1977ad3b2c574ed98c5d290ae114df"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
