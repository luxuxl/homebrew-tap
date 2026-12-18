class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.1-test"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.1-test/webdav-mount-1.0.1-test-arm64.tar.gz"
    sha256 "61605b9b47cc44442dd7b03479eaa7d0ff9990155dd181cd7a5966405d5041c4"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.1-test/webdav-mount-1.0.1-test-amd64.tar.gz"
    sha256 "8563baf941f1b5fec9f7aeff911e0a7e7c09cbd55b36a8f7f0741564357730dc"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
