class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.19"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd_0.2.19_darwin_arm64.tar.gz"
      sha256 "4de213aaa0165f3faea7d0ebfcb8732119c39530df13578250d33b3a28c13ccd"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd_0.2.19_darwin_amd64.tar.gz"
      sha256 "18ccf3953e29db225edd590ad85a7c9e5189a9da14ab1344b88cbe7289fd6cd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd_0.2.19_linux_arm64.tar.gz"
      sha256 "37a74728ed34a85416f1d9672f06a7acc86bf33323e181a8f4ea4b826cffedb1"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.19/rfabricd_0.2.19_linux_amd64.tar.gz"
      sha256 "786b8f5df81f086fcf1d66017a329a506bf112c1bee65a7aaab6d65035a60188"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
