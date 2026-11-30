class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.20"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd_0.2.20_darwin_arm64.tar.gz"
      sha256 "9ac724f6313132ade732b8f2981f37773018fd43dcfa7aa564a8d80b0920056c"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd_0.2.20_darwin_amd64.tar.gz"
      sha256 "5a1ed8848b1f2d38629ae52e2881bd49c274c3875a2fbc6b9ef01e72e63afa4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd_0.2.20_linux_arm64.tar.gz"
      sha256 "0f548af08dd722c8a60506569345e22beadbfcd786b719ebb103fc313e22cae0"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd_0.2.20_linux_amd64.tar.gz"
      sha256 "aaebdc714bb4a4f297a8ce10ed904def573ff16c5f5dac7d78bd49974199142f"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
