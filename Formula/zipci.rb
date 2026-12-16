class Zipci < Formula
  desc "Self-hosted CI runner using Firecracker snapshots"
  homepage "https://github.com/vtemian/zipci"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.0/zipci-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ff90e452dfd70cd84a82cd8cb6d6beb757d60decbfe634d40d363f354e9e096f"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.0/zipci-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a813b1286c71b15b54bdf506dd2c2e99d136bb9eb357c7f8063886e266f2749c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.0/zipci-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8b32c06636920bb14c63bc0b037a6762d8e62261cc9e2655161b344be2f08fe"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.0/zipci-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9d55493e4224798940912aab8d02680556418093bdf498e4fae02c7084ca0df"
    end
  end

  def install
    bin.install "zipci"
    (share/"zipci").install "Cargo.toml", "LICENSE", "README.md", "THIRD-PARTY-NOTICES", "docs", "scripts", "zipci.toml"
  end

  test do
    assert_equal "zipci #{version}", shell_output("#{bin}/zipci --version").strip
    system bin/"zipci", "init"
    assert_match "[jobs.verify]", (testpath/"zipci.toml").read
  end
end
