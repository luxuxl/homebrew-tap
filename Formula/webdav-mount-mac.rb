class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.12"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.12/webdav-mount-1.0.12-arm64.tar.gz"
    sha256 "d4417d18a339363ae13612eea240276f29fbabe6294972215a5a607de3840b68"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.12/webdav-mount-1.0.12-amd64.tar.gz"
    sha256 "eb6d8ec88144ee478f10834c7110c87e77a28e547c3db3925c80e9a022ce57d8"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
