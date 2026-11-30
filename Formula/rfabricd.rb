class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.23"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd_0.2.23_darwin_arm64.tar.gz"
      sha256 "19d9d972aebb95c1a92df3ec0541864c143ce1b770c7a38370dd15cfaca3d9f9"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd_0.2.23_darwin_amd64.tar.gz"
      sha256 "ce0d0b3b6d066e0a0a53e3aa902f139143637b3e501a61aa65fa2fe01daae290"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd_0.2.23_linux_arm64.tar.gz"
      sha256 "80a396aadf2a28ff9b14c6a6ce402c96e75eabfd8c7202502c997d51efde3b5d"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.23/rfabricd_0.2.23_linux_amd64.tar.gz"
      sha256 "1ee47680b44389e98e53465d1e89a4db53a7e43818a8237264185928010517c5"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
