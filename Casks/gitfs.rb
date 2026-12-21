cask "gitfs" do
  version "3.0.0"
  sha256 "b57b7fb9c5855d770529a55944c1065aca21fdd32e92bdcc3c78b1f613b1d0cc"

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
