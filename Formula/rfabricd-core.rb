class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd-core_0.2.19_darwin_arm64.tar.gz"
      sha256 "4736d900648945c484b392f5dbd38d5a4c97328e09cca4ea86866e1b07c1903c"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd-core_0.2.19_darwin_amd64.tar.gz"
      sha256 "1207bd3d3b291c43e4d634953957cb5dfd1ae4aca90889dffc4f3471858a261f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd-core_0.2.19_linux_arm64.tar.gz"
      sha256 "452addc36c222c786817088748a35757040ce2ee64d01a0c5fc7f44c88fc0f88"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd-core_0.2.19_linux_amd64.tar.gz"
      sha256 "af20a4076e31fce5a3820e0c7c96b7a688f8f3d1f8885096c7e0f7188e861aea"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
