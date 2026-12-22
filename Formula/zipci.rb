class Zipci < Formula
  desc "Self-hosted CI runner using Firecracker snapshots"
  homepage "https://github.com/vtemian/zipci"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.1/zipci-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "cdfad13cc001c9b0c56d60bd6362d80103d18f16771c5903a2c9cb301f0f1919"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.1/zipci-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "c3d385ec882422441a71691f92c46f250807aa3c8003411bff6f039c34b8639d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.1/zipci-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bc4d2917969be42d6e1fc4c34745980cd77d8e9946f8579f460c94c23d649a44"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.1/zipci-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "97d49a274a4557edf0b698a0b832a8e9510d20ff9c70043ba7b36ee218500e3f"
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
    controls = JSON.parse(shell_output("#{bin}/zipci --help --json")).fetch("run_control")
    assert_equal "write", controls.dig("commands", "start", "access")
    assert_equal 124, controls.dig("wait", "exit_codes", "timeout")
    assert_equal (share/"zipci/skills/zipci/SKILL.md").read.strip, shell_output("#{bin}/zipci client skill").strip
    system bin/"zipci", "client", "init"
    assert_match "dry_run", shell_output("#{bin}/zipci server setup --dry-run --json")
    assert_match "[jobs.verify]", (testpath/"zipci.toml").read
  end
end
