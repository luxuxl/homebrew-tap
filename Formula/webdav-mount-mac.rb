class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.3"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.3/webdav-mount-1.0.3-arm64.tar.gz"
    sha256 "887517f279e991bd8d3b1920a45648ba3cc0b7d953533892dc7ec275c4fd1af3"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.3/webdav-mount-1.0.3-amd64.tar.gz"
    sha256 "2c2a2362c0822bc55642a74b17eb9f276b32387e60096a3982b06de2390569dd"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
