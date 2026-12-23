# vtemian/homebrew-tap

Homebrew packages for [GitFS](https://github.com/vtemian/gitfs), [zag](https://github.com/vtemian/zag) and [ZipCI](https://github.com/vtemian/zipci).

## GitFS

On Apple silicon with macOS 26 or later, Homebrew runs the signed installer and links `gitfs` to the helper in `/Applications/GitFS.app`. Enter your Mac administrator password when prompted.

```sh
brew install --cask vtemian/tap/gitfs
gitfs --version
```

Before the first mount, enable **GitFS** in **System Settings → General → Login Items & Extensions → File System Extensions**. Run `open /Applications/GitFS.app` in Terminal to check the extension or open its settings.

To switch an existing 3.0.0 ZIP installation managed by Homebrew to the installer, unmount your GitFS volumes and run `brew reinstall --cask vtemian/tap/gitfs`. The app version stays the same.

To try GitFS with a [local repository](https://gitfs.md/docs/mounts/#local-example), follow the setup through `mkdir "$work/mount"`, then run these commands on macOS.

```sh
gitfs "$work/remote.git" "$work/mount"
ls "$work/mount"
umount "$work/mount"
```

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
