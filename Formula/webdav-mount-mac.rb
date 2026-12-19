class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.5"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.5/webdav-mount-1.0.5-arm64.tar.gz"
    sha256 "87ce726a15a623883625776140620b8baf1c080c3bf79f26fd5628fa9a0daab5"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.5/webdav-mount-1.0.5-amd64.tar.gz"
    sha256 "cf678416e9ba48f79e6e84da43bb67bbdc973315ebde9808775d79b4b971ad79"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
