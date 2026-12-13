class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.25"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.25/rfabricd_0.2.25_darwin_arm64.tar.gz"
    sha256 "ea0afcecdc66d047cb7ff3e037ad3ded11803d82c4cc51eba6e7e4590a95c8ab"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.25/rfabricd_0.2.25_linux_arm64.tar.gz"
      sha256 "2dc01ab01f99e902185dddd77f68a4928476801eaeb3596a69f14e990c5968be"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.25/rfabricd_0.2.25_linux_amd64.tar.gz"
      sha256 "e75db3f6158786d1c0905cb0188b41b37ec09d0b954a2ab197a309befce3adc8"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
