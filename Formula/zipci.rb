class Zipci < Formula
  desc "Self-hosted CI runner using Firecracker snapshots"
  homepage "https://github.com/vtemian/zipci"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.2/zipci-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "d39cdb880deb9e01ee82012ab7b74259fdbd3e7bfbe31166c6654178134c4d82"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.2/zipci-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "db712d0312dc0005686243ea6632f2393bcaf14d1993cc02d9c94908c21903a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.2/zipci-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d01ef02c63929aa5e8c11e526ccf7618abf35d055274d5cd26cfbbdf991989db"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.1.2/zipci-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a10e2247a25a8e45bc95919a775451b3ba08615f02d45aa3391d48381ea76230"
    end
  end

  def install
    bin.install "zipci"
    (share/"zipci").install "Cargo.toml", "LICENSE", "README.md", "THIRD-PARTY-NOTICES", "docs", "scripts", "skills", "zipci.toml"
  end

  test do
    assert_equal "zipci #{version}", shell_output("#{bin}/zipci --version").strip
    assert_match "onboard", shell_output("#{bin}/zipci client --help")
    assert_equal (share/"zipci/skills/zipci/SKILL.md").read.strip, shell_output("#{bin}/zipci client skill").strip
    system bin/"zipci", "client", "init"
    assert_match "dry_run", shell_output("#{bin}/zipci server setup --dry-run --json")
    assert_match "[jobs.verify]", (testpath/"zipci.toml").read
  end
end
