class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.17"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd_0.2.17_darwin_arm64.tar.gz"
      sha256 "7c2066a7ba60de80bce3932dd14ed62b9da182708f36ddb8b7bc3beed8e662cc"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd_0.2.17_darwin_amd64.tar.gz"
      sha256 "549520bd3153f4a005135fcc60ca51c58a657f6d1eaa83eeca76a0e0ea5da71c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd_0.2.17_linux_arm64.tar.gz"
      sha256 "4320f584d55c487ba39b240626de699366a20cc07ac2cceab5b8bdda2c1f5cbc"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd_0.2.17_linux_amd64.tar.gz"
      sha256 "48c2da252e52e0cc7adbe15d548201910a25f199d374113524fb6aea25e001c7"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
