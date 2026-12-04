class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.5/k9s-macos-arm64.tar.gz"
      sha256 "8b50d48ff21ade9e8c46095e54fe3e18f795ec34287e44af0900938267d05099"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.5/k9s-macos-x86_64.tar.gz"
      sha256 "ff345fc6925d73ee39b20b347da195ad28eaaf3c00479b48d1e339940c4981f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.5/k9s-linux-x86_64.tar.gz"
      sha256 "fbc2c000bc9dbedb882d741f23129f1ec47e6ea0e26177350087441b067f649c"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
