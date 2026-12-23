cask "gitfs" do
  version "3.0.0"
  sha256 "e24de777a320f528607002b5297e8f721a5da217b55cb34c44bd5030850d9e35"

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
