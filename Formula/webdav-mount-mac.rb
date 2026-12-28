class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.13"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.13/webdav-mount-1.0.13-arm64.tar.gz"
    sha256 "fba6c54a1c88c0275d0ae3f5f64d49a580692b046e1e8acc71aedb5d63940caf"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.13/webdav-mount-1.0.13-amd64.tar.gz"
    sha256 "8df263a72d757335ac5dad1a8018b9b7eeaa37d5fc4d674efa3252204eebcae7"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
