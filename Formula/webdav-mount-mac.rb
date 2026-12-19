class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.6"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.6/webdav-mount-1.0.6-arm64.tar.gz"
    sha256 "77dd20e86e36e890d8b13da4dc131ed56867a99e66fbae8eba930270049b3e88"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.6/webdav-mount-1.0.6-amd64.tar.gz"
    sha256 "22f72e7465f1d07e1c614d69eee886277c30023555cc2ab477705833871966c7"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
