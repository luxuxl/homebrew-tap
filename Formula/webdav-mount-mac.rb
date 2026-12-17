class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.0"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.0/webdav-mount-1.0.0.arm64.tar.gz"
    sha256 "209ee73b5e2d801eec47184c41c733bd2d98e94cae9a5e85ae8bd3edfc837536"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
