class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd-core_0.2.22_darwin_arm64.tar.gz"
      sha256 "4395857c016c61090456f0bf6ca97ac6bcbbf5b5e62e69edaa3fd1842555f771"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd-core_0.2.22_darwin_amd64.tar.gz"
      sha256 "26041f8a04af6757100bd2474c8245ae67a50b2c6a5e0299c21d1ccb2c72ab0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd-core_0.2.22_linux_arm64.tar.gz"
      sha256 "5f508d3cc5db7d8a07c78f9af08afde26c1028bb377c5b3185385855243fc21f"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd-core_0.2.22_linux_amd64.tar.gz"
      sha256 "191252e693277d8b88dfe96e425c62cbe8a507a9479e45894a827116024e7d30"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
