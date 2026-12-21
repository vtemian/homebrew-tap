cask "gitfs" do
  version "2.5.0"
  sha256 "5faaa26acbd60ddd8422d6ab21c27692c352e7840cde6cda9a9aba131049ac7b"

  url "https://github.com/vtemian/gitfs/releases/download/macos-v#{version}/GitFS-#{version}-macos-arm64.zip"
  name "GitFS"
  desc "Mount a Git branch as a directory and browse its history"
  homepage "https://gitfs.md/"

  livecheck do
    url "https://github.com/vtemian/gitfs.git"
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "GitFS.app"
  binary "#{appdir}/GitFS.app/Contents/Helpers/gitfs"

  caveats <<~EOS
    Open GitFS once and enable GitFS in System Settings →
    General → Login Items & Extensions → File System Extensions.
  EOS
end
