class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.26"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.26/rfabricd_0.2.26_darwin_arm64.tar.gz"
    sha256 "ed23732708a966d234490c6cb6d826962e7ef03c265c63f18316c89ab4e164b8"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.26/rfabricd_0.2.26_linux_arm64.tar.gz"
      sha256 "5bb2f802cd8d214c50012fedd2f16f4617a1237d3914c6b7ea4209736885d6ae"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.26/rfabricd_0.2.26_linux_amd64.tar.gz"
      sha256 "819e9320cf51968c58be636e0c15fe4d90626d8eedd0d359c9c7ee099f5c7e43"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
