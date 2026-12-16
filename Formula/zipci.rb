class Zipci < Formula
  desc "Self-hosted CI runner using Firecracker snapshots"
  homepage "https://github.com/vtemian/zipci"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.1/zipci-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "22fc3b797d9122f5c32714311e859e982cbe574313e54b3ce396f4b7ff9721d6"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.1/zipci-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "09c5746ffff7587f5ba5d8f3e76a3e35f16ff15200b7c22bf2581151b95cf177"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.1/zipci-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3aa6816cc7b0254e9ce5f41a9b731857c2715e216ed989995d93da73bfe3ea4a"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.1/zipci-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7616d0ed31ef3f065c0099d461054305d2126d319c66168c546d6dd872ab3a2f"
    end
  end

  def install
    bin.install "zipci"
    (share/"zipci").install "Cargo.toml", "LICENSE", "README.md", "THIRD-PARTY-NOTICES", "docs", "scripts", "zipci.toml"
  end

  test do
    assert_equal "zipci #{version}", shell_output("#{bin}/zipci --version").strip
    system bin/"zipci", "client", "init"
    assert_match "dry_run", shell_output("#{bin}/zipci server setup --dry-run --json")
    assert_match "[jobs.verify]", (testpath/"zipci.toml").read
  end
end
