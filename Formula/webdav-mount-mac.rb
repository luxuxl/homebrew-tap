class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.1"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.1/webdav-mount-1.0.1-arm64.tar.gz"
    sha256 "0598db6894075d205fd31ec8e3f71e6a8101e134175efada03705912788d76d4"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.1/webdav-mount-1.0.1-amd64.tar.gz"
    sha256 "10d590c64b2854277b97703a7aea09e8fb2e9d445bf1b897448a4e83c7c7748b"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
