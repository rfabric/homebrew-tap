class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd-core_0.2.21_darwin_arm64.tar.gz"
      sha256 "ecd126d45909e05c4824b559dceb43da9a10867149a01bbea9c89b13e7b64306"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd-core_0.2.21_darwin_amd64.tar.gz"
      sha256 "3c06ced7aa40236ed89a39f7b516f483f80333154fab962dbc11f32f166374f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd-core_0.2.21_linux_arm64.tar.gz"
      sha256 "9666c734faf78d6fd2ee713c3f1b7b7df2e1c95c2c97f29721f91de7a818df3e"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd-core_0.2.21_linux_amd64.tar.gz"
      sha256 "5df00d1be2c92a90f27cd988879b3e5dbb756c885f905f27094a1b6604da4ba7"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
