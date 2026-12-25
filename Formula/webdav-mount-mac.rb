class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.10"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.10/webdav-mount-1.0.10-arm64.tar.gz"
    sha256 "98ceb1571e24b5880824a602e7e848862ea008628a29cb701ad53b9b05d0ea46"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.10/webdav-mount-1.0.10-amd64.tar.gz"
    sha256 "20032d789957051f1da923e4adf97910127bea42fead5886d672f94654db23b3"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
