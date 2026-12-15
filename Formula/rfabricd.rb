class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.27"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.27/rfabricd_0.2.27_darwin_arm64.tar.gz"
    sha256 "b05cadee395fac2eec2cac907df7be44f46e690f12233f0929802b8ae22be347"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.27/rfabricd_0.2.27_linux_arm64.tar.gz"
      sha256 "6a078e414763960a277f99e4ee15ade70736b7bd7b45f9f0727871627b19e3be"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.27/rfabricd_0.2.27_linux_amd64.tar.gz"
      sha256 "83bb0d2ac3e485a9e662529bae0f1449ff2c09941bda6e3069f99fe45399e14d"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
