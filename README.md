# vtemian/homebrew-tap

Homebrew packages for [GitFS](https://github.com/vtemian/gitfs), [zag](https://github.com/vtemian/zag) and [ZipCI](https://github.com/vtemian/zipci).

## GitFS

On Apple silicon with macOS 26 or later, install the signed app and its command-line tool.

```sh
brew install --cask vtemian/tap/gitfs
open -a GitFS
gitfs --version
```

In **System Settings → General → Login Items & Extensions → File System Extensions**, enable **GitFS**. Then [mount a local repository](https://gitfs.md/docs/mounts/#local-example).

## Install zag

```bash
brew tap vtemian/tap
brew install zag
```

## Update zag

```bash
brew update
brew upgrade zag
```
