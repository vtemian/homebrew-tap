class Zipci < Formula
  desc "Self-hosted CI runner using Firecracker snapshots"
  homepage "https://github.com/vtemian/zipci"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.0/zipci-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c81f803768a7d3c93bc1e88305f8ed59cd3fc02531eaac499680a9ef13f2398"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.0/zipci-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5cb1b6493939aa32eff43fdb5f57999ff5716df6c6bffe4fc6ecf6fcb7d15d32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.0/zipci-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b099d10732b871f428652040176e0df1281a43d50f9d31c052b29192944280b"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.0/zipci-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f1f2cd7fd1b9431537843c54ea5bf0f75501c59565a54780b2d148435a563ec"
    end
  end

  def install
    bin.install "zipci"
    (share/"zipci").install "Cargo.toml", "LICENSE", "README.md", "THIRD-PARTY-NOTICES",
                            "docs", "scripts", "skills", "zipci.toml"
  end

  test do
    assert_equal "zipci #{version}", shell_output("#{bin}/zipci --version").strip
    assert_match "onboard", shell_output("#{bin}/zipci client --help")
    assert_match "--digest", shell_output("#{bin}/zipci service --help")
    assert_equal (share/"zipci/skills/zipci/SKILL.md").read.strip, shell_output("#{bin}/zipci client skill").strip
    system bin/"zipci", "client", "init"
    assert_match "dry_run", shell_output("#{bin}/zipci server setup --dry-run --json")
    assert_match "[jobs.verify]", (testpath/"zipci.toml").read
  end
end
