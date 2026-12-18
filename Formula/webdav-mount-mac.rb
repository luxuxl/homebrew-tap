class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.4"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.4/webdav-mount-1.0.4-arm64.tar.gz"
    sha256 "e6b646fb6982be2922c69d612326a8abb72bd26684a0dd186a36ff5a7000e3f9"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.4/webdav-mount-1.0.4-amd64.tar.gz"
    sha256 "5e761e785efa3c36c0af34b1a9ae25bee07a03118ab6dc85b109cd1f888233fb"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
