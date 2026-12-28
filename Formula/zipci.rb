class Zipci < Formula
  desc "Self-hosted CI runner using Firecracker snapshots"
  homepage "https://github.com/vtemian/zipci"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.2/zipci-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "0e5f93f75ffa9ce923112c7b0798a41529a7263ca5b215fe11fe3ff0ab759fb9"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.2/zipci-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "47eb949aec6fe9c3ff0ac3acc73d4fe162575bd65ff091bcb92019d24bc23adf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.2/zipci-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a132a254135aa184493a105c7658ac8cfe212e836c0d2f9361b9f2351177e90"
    end
    on_intel do
      url "https://github.com/vtemian/zipci/releases/download/v0.2.2/zipci-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "24783fb6ece03368cdc04acb01a800716b5a80b850e264cd07faa54f06290ac2"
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
