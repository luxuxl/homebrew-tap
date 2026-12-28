class MacWebdavMount < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/mac-webdav-mount"
  version "1.0.14"

  on_arm do
    url "https://github.com/luxuxl/mac-webdav-mount/releases/download/v1.0.14/webdav-mount-1.0.14-arm64.tar.gz"
    sha256 "6b3841e8f009caf3b52fea32b2e8a9d3141071890eff5bbc4883a882a2f3c670"
  end

  on_intel do
    url "https://github.com/luxuxl/mac-webdav-mount/releases/download/v1.0.14/webdav-mount-1.0.14-amd64.tar.gz"
    sha256 "4976cbb63a588525ada792e2dea6f4677127977ea34a1990e3e6e16a4c9eafe9"
  end

  def install
    bin.install "webdav-mount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/webdav-mount -h 2>&1")
  end
end
