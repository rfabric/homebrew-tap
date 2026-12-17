class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.30"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.30/rfabricd_0.2.30_darwin_arm64.tar.gz"
    sha256 "7ad7de90016e065207f1cfc5cf545a339fc1ae965cd28f372600796626420b63"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.30/rfabricd_0.2.30_linux_arm64.tar.gz"
      sha256 "78f4f7869f2c5d7bf0ada0a8ac2c653f38f199c50c55cd5e192f02eaa2b8416d"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.30/rfabricd_0.2.30_linux_amd64.tar.gz"
      sha256 "6e8a4bf7f08b85ed5a827b42730f11865078ad6a90cf5be2ed4c757bcbec2aad"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
