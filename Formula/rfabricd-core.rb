class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd-core_0.2.14_darwin_arm64.tar.gz"
      sha256 "4e4f32f7e2a6dae3a667070d017d19b9035577ee704324777cc763b25e983a52"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd-core_0.2.14_darwin_amd64.tar.gz"
      sha256 "0ad47634cbaa6c9f889d41207ccf462f493bc6a5e39691565ec550b9e67afc7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd-core_0.2.14_linux_arm64.tar.gz"
      sha256 "a774d4605ca2d5f1a84105821e5add2e48dca3fee8ba2358eee466e3e24d0687"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd-core_0.2.14_linux_amd64.tar.gz"
      sha256 "4c7eade82710d506eecbba5a049ad0d7d772eba00374f11404deb11d8c31acdc"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
