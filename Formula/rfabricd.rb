class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.32"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.32/rfabricd_0.2.32_darwin_arm64.tar.gz"
    sha256 "6f0e366e214218dae4ce72451eeb4e5d9b142cef905b336c80cb17f58e1cf1ce"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.32/rfabricd_0.2.32_linux_arm64.tar.gz"
      sha256 "d0101133d0f6a516a2c5ef103661ad89699b061efd31979539a67f79f2fc0516"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.32/rfabricd_0.2.32_linux_amd64.tar.gz"
      sha256 "1011fa7e67c463a1b0999ba3fa43fd8279fb00e8a3d306ab73fc0806b9ffc24a"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
