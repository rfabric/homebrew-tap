class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.28"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.28/rfabricd_0.2.28_darwin_arm64.tar.gz"
    sha256 "27b8a276b637dc2bf395c771bcfd306c686572d9adcefe0ee4051bfedd74e1c7"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.28/rfabricd_0.2.28_linux_arm64.tar.gz"
      sha256 "98dc35bc6ddaa8c3584ab4b86ce9be287919223fff0314454e7b4e885ad91261"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.28/rfabricd_0.2.28_linux_amd64.tar.gz"
      sha256 "e43c9ba3f715e1c77e05e00e9d2386af99203d6636563e8c6d5f3ebd73dba8db"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
