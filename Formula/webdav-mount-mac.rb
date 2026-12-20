class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.8"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.8/webdav-mount-1.0.8-arm64.tar.gz"
    sha256 "b9fa131731f6fa4d7cefefffb435e6ece597200d60dcd2ed58dd591df5dd857f"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.8/webdav-mount-1.0.8-amd64.tar.gz"
    sha256 "5b7dccbced6c3c5fac0a48c9668769649b219f9200eb47cbe1fa0f7b9df33683"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
