class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.14/k9s-macos-arm64.tar.gz"
      sha256 "ea8ec2c8e0b6c60e6195d9d22ffedc736d8cd312d9c62d7c887c61562d381571"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.14/k9s-macos-x86_64.tar.gz"
      sha256 "95ff838b2ebd7c1d379611c71b349529d07eaf8c99a44078ebc09ed7b2c13457"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.14/k9s-linux-x86_64.tar.gz"
      sha256 "f00d62303362c88230cf3dc86646d2b2b4c0024518065ccc7ae348447789ee12"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
