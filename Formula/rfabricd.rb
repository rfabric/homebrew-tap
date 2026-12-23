class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.31"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.31/rfabricd_0.2.31_darwin_arm64.tar.gz"
    sha256 "123a242bbb91d6efedbc263981e3a0a439b14fc316a1fd5e98de76b2614cc2d2"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.31/rfabricd_0.2.31_linux_arm64.tar.gz"
      sha256 "c8f7797eff2248c6f8a8f8c3ca4bf9eb90ac2949ab56ebe5c513e0ac0eee047a"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.31/rfabricd_0.2.31_linux_amd64.tar.gz"
      sha256 "3e5cac989e58854d47fb4d07d17660c5e9f6eec86db0308007d0ed0dd2900744"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
