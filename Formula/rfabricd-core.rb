class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.27"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.27/rfabricd-core_0.2.27_darwin_arm64.tar.gz"
    sha256 "70e84b6f96a47c2b8c73c8e35f79eb1a1659e764c4bf99cddc8d99ce5d9b1bd8"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.27/rfabricd-core_0.2.27_linux_arm64.tar.gz"
      sha256 "705afc93ed8410a495a93aea02e4ef146f91f09f38e0d41ec9eed9a9f97f0054"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.27/rfabricd-core_0.2.27_linux_amd64.tar.gz"
      sha256 "e5aea63f8396c81e0d9a21d6c763bfc96ddd76744bb838e14b47bf5eae89a932"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
