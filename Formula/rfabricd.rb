class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.33"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.33/rfabricd_0.2.33_darwin_arm64.tar.gz"
    sha256 "69f644c3e8667c0f22e7cbe587fcb89d221635f8ba101181bbdfed407154cdfa"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.33/rfabricd_0.2.33_linux_arm64.tar.gz"
      sha256 "d0d96a175433d074254e57e10a9b1f659dd5492fea1ac51c698f1790c68dd392"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.33/rfabricd_0.2.33_linux_amd64.tar.gz"
      sha256 "ef107e650955250c82d2a05851271ac6ef0729130bed1a8d3250a2f9f2549bcd"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
