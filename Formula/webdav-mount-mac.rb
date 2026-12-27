class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.11"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.11/webdav-mount-1.0.11-arm64.tar.gz"
    sha256 "30cf34c565a5e33d496c2768d3e989274ae0d9d3a9ac9cd6bbe9bb11ab030069"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.11/webdav-mount-1.0.11-amd64.tar.gz"
    sha256 "3bb30337ddcf0ba77ba399ef3709668c27f7452adf6c6f55467a6eecd814366f"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
