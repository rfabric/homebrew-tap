class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.29"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.29/rfabricd_0.2.29_darwin_arm64.tar.gz"
    sha256 "eb89248b7bd77240c61d612cae03361b852c72f7ea98eacf8c71c5dbb4fb29e8"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.29/rfabricd_0.2.29_linux_arm64.tar.gz"
      sha256 "4e8a8cff699fce87a039e4b09f3bd44cb6c409646871e048a48f52340d54121e"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.29/rfabricd_0.2.29_linux_amd64.tar.gz"
      sha256 "f4ed6b709243049630448eb9c8ef43bc4374d21fb44200bef0c7461ecce9edde"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
