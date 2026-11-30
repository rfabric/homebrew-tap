class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd-core_0.2.23_darwin_arm64.tar.gz"
      sha256 "594d4038d8bd7cb647e5ba704c9fe729f353f1f55f854e5a086dd38690ed2da0"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd-core_0.2.23_darwin_amd64.tar.gz"
      sha256 "45e906333dbcaaae46e5d5c15d4b7dff936f49460541892a88b18470b4399a10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd-core_0.2.23_linux_arm64.tar.gz"
      sha256 "2faebed749d76b3886be6608dda949402caa49c13ff9c0c6e539ae0e35f16d57"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd-core_0.2.23_linux_amd64.tar.gz"
      sha256 "a6e3f1de83e6a6d6b2978ac48c6af1d1d446e32d7e604f0d64717747b082e4e7"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
