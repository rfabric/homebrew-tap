class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd-core_0.2.16_darwin_arm64.tar.gz"
      sha256 "e24b384259b2954f30ad8ecefd51c0b5b2fe76d81eb00ae035d22b2a4925ad09"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd-core_0.2.16_darwin_amd64.tar.gz"
      sha256 "d6e3702597b547f96b0106b39792e3e8a17708fd2c87c5c7e32bf1d416b52dbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd-core_0.2.16_linux_arm64.tar.gz"
      sha256 "39abd216a7ad99de7e9eb29cab4253543f0259179814c2130bb3888911a0c5cb"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd-core_0.2.16_linux_amd64.tar.gz"
      sha256 "45d8d7115392545f1d3892a01e48a8f9c702bd7bb91caebd012e4b2d864d02b4"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
