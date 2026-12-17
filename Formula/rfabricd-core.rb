class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.30"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.30/rfabricd-core_0.2.30_darwin_arm64.tar.gz"
    sha256 "82f019584078890f815be6f5255c8e10a610d0f0e1f7ce1c787820c074a6c145"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.30/rfabricd-core_0.2.30_linux_arm64.tar.gz"
      sha256 "2691b9dd9ce7e20ef9b8e21c0e5f50c5e11d801d230046532d46b5a7c5231258"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.30/rfabricd-core_0.2.30_linux_amd64.tar.gz"
      sha256 "b57ea9b77524470ad606495acd68bb775920e382beae51e4bf250b876eb080ce"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
