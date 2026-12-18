class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.2"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.2/webdav-mount-1.0.2-arm64.tar.gz"
    sha256 "9163b87a28b8bd032aa5197750db5241e213aa69204c75554c65b8825985fd7f"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.2/webdav-mount-1.0.2-amd64.tar.gz"
    sha256 "d2e01c970c4a180c809f936fb4c2458e71cad3a47f3bd334c4467b51b54bc89f"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
