class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.19/k9s-macos-arm64.tar.gz"
      sha256 "bebca53e50591b6d58715210ca98019d0b1fbd8bddfc784cf94d8e32e1c1bf97"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.19/k9s-macos-x86_64.tar.gz"
      sha256 "0a85fabd25111ba11fd2918276655666fcd1572859e94b6eac2b454595d763f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.19/k9s-linux-x86_64.tar.gz"
      sha256 "3a45c4db48a79dfeb08d3447ff863de10a10d800730caf03b7d09138d1af4957"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
