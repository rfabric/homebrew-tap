class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.21"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd_0.2.21_darwin_arm64.tar.gz"
      sha256 "88c0ed4aac796b710955cd25280bce826616d66b1f2ad6b99bca6620e0dd5215"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd_0.2.21_darwin_amd64.tar.gz"
      sha256 "5b2147654d294184723e7e158be045734680e9105898981f6aff8e47dfa65b13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd_0.2.21_linux_arm64.tar.gz"
      sha256 "f2e01035a3e3d71eb23b291a7ee6dd2ed0d902be34cc973a6b5e6f21806b0981"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.21/rfabricd_0.2.21_linux_amd64.tar.gz"
      sha256 "7f78356726655b3c241e0b4530bb5538adacef51cf75c1e8139c81a2b7f751f4"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
