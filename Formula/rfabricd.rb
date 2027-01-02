class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.34"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.34/rfabricd_0.2.34_darwin_arm64.tar.gz"
    sha256 "b0e5580a1017a6dc95df009b12ecba20ec0048970dfedfac8c50005f59e3f5cc"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.34/rfabricd_0.2.34_linux_arm64.tar.gz"
      sha256 "b1f71373599976ec217a1adcc3ab745e5c053767b3a40fcaf55a4d55d98ebe62"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.34/rfabricd_0.2.34_linux_amd64.tar.gz"
      sha256 "0a68bcab7ab76c0673d1a124a46d320a05dac16f49c87470699d643a9a57a11e"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
