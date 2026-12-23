cask "gitfs" do
  version "3.0.0"
  sha256 "15b65acfbde606d5de80e8651082f34ab39c4560950168822132d2819d741749"

  url "https://github.com/vtemian/gitfs/releases/download/macos-v#{version}/GitFS-#{version}-macos-arm64.pkg"
  name "GitFS"
  desc "Mount a Git branch as a directory and browse its history"
  homepage "https://gitfs.md/"

  livecheck do
    url "https://github.com/vtemian/gitfs.git"
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  pkg "GitFS-#{version}-macos-arm64.pkg"
  binary "/Applications/GitFS.app/Contents/Helpers/gitfs"

  uninstall pkgutil: "^md\\.gitfs\\.pkg$"

  caveats <<~EOS
    Before the first mount, enable GitFS in System Settings →
    General → Login Items & Extensions → File System Extensions.
    To check the extension from Terminal, run:
      open /Applications/GitFS.app
  EOS
end
