class K9s < Formula
  desc "Fast, async-first Kubernetes terminal UI written in Rust"
  homepage "https://github.com/ksc98/k9s"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.4/k9s-macos-arm64.tar.gz"
      sha256 "23e1423c1c07a15072f8a2adfffc958e9817ce5b00aad61ce388059c5393abd6"
    end
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.4/k9s-macos-x86_64.tar.gz"
      sha256 "e9214323f577df3e968b058689dcc79449d9e24f5d4a92cb50df3e5c47d9df5b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ksc98/homebrew-tap/releases/download/k9s-v0.1.4/k9s-linux-x86_64.tar.gz"
      sha256 "8e6b59527647ff7f03a878beea86b3be401b9ca820fb5b051f8cc6ea6642169f"
    end
  end

  def install
    bin.install "k9s"
  end

  test do
    assert_match "k9s #{version}", shell_output("#{bin}/k9s --version")
  end
end
