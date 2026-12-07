class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.13/k9s-macos-arm64.tar.gz"
      sha256 "b6a4a09adcc4080ae1aafafcdfdff07b19f77b2aec5fd64f399cbf0ce0ecf683"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.13/k9s-macos-x86_64.tar.gz"
      sha256 "d57f1dd8a048f1d344f4cc45d55a1744e63e6034c1fbceef8cf9baa7f0c3e1e9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.13/k9s-linux-x86_64.tar.gz"
      sha256 "a17ef0ebf77efa31a16ad4f72db699880585a85a8866db0e0928d526aa0324b1"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
