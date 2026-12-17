class Macdavdisk < Formula
  desc "Mount WebDAV as a macOS disk via a user-space NFSv3 server"
  homepage "https://github.com/luxuxl/macdavdisk"
  version "latest"

  on_arm do
    url "https://github.com/luxuxl/macdavdisk/releases/download/v1.0.0/davmount-1.0.0.arm64.tar.gz"
    sha256 "e4fe1bda2e19c3f94f30fb4aa547afb39a4c5562d7ac08e967692a0018b095ad"
  end

  def install
    bin.install "davmount"
  end

  test do
    assert_match "WebDAV base URL", shell_output("#{bin}/davmount -h 2>&1")
  end
end
