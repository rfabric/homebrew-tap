class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.32"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.32/rfabricd-core_0.2.32_darwin_arm64.tar.gz"
    sha256 "1fdca512aeed646ecf02deedd7c3030ceeff4e5833ffd15cc5753e8f766810f1"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.32/rfabricd-core_0.2.32_linux_arm64.tar.gz"
      sha256 "e68352e766250b1840e3d6619483f8582f1f2096aabdd5a08ed5ce0ef057a711"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.32/rfabricd-core_0.2.32_linux_amd64.tar.gz"
      sha256 "7d0cab81553da153be49fe2f6a21892f4292b791a625ca917463ba9cd5528a74"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
