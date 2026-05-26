class Zag < Formula
  desc "Composable agent development environment"
  homepage "https://github.com/vtemian/zag"
  version "0.1.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zag/releases/download/v0.1.0-alpha.1/zag-v0.1.0-alpha.1-aarch64-macos.tar.gz"
      sha256 "662c36064775b52bfe630d6fda37f53dd4cfc9e8979d77b9be2a41d9ad96ce72"
    end
    on_intel do
      url "https://github.com/vtemian/zag/releases/download/v0.1.0-alpha.1/zag-v0.1.0-alpha.1-x86_64-macos.tar.gz"
      sha256 "PLACEHOLDER_INTEL_MACOS_SHA256"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vtemian/zag/releases/download/v0.1.0-alpha.1/zag-v0.1.0-alpha.1-x86_64-linux-musl.tar.gz"
      sha256 "PLACEHOLDER_INTEL_LINUX_SHA256"
    end
    on_arm do
      url "https://github.com/vtemian/zag/releases/download/v0.1.0-alpha.1/zag-v0.1.0-alpha.1-aarch64-linux-musl.tar.gz"
      sha256 "PLACEHOLDER_ARM_LINUX_SHA256"
    end
  end

  def install
    bin.install "zag"
  end

  test do
    system "#{bin}/zag", "auth", "list"
  end
end
