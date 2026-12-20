class WebdavMountMac < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/webdav-mount-mac"
  version "1.0.7"

  on_arm do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.7/webdav-mount-1.0.7-arm64.tar.gz"
    sha256 "56186aeed29f065d14160c545338bb2a53f9e3428d3e2a8caaf0ba9489c36d72"
  end

  on_intel do
    url "https://github.com/luxuxl/webdav-mount-mac/releases/download/v1.0.7/webdav-mount-1.0.7-amd64.tar.gz"
    sha256 "ff1c156d4f68afe4217bf2acb1f2ee71b31c5bde36d091dff18d10c559ec3006"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
