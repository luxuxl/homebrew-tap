class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.9"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.9/webdav-mount-1.0.9-arm64.tar.gz"
    sha256 "e407acbe90e2506e8fba291811246934548fdb4fbd78c15dbe2b48a757d9c6c5"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.9/webdav-mount-1.0.9-amd64.tar.gz"
    sha256 "93131c68819144c05204308eebcee6cbf92aad8a4a86e6261ecb2516b1f720c9"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
