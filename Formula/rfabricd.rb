class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.16"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd_0.2.16_darwin_arm64.tar.gz"
      sha256 "c4ab4c13909df4a554dba023fc59a6bfc4cafb64b66edbea7c75fe079272ac52"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd_0.2.16_darwin_amd64.tar.gz"
      sha256 "8722e51b018bc46abae973ce932942dfe1b8a8e5a3fa641283cc87bd1643e28e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd_0.2.16_linux_arm64.tar.gz"
      sha256 "a0cce3473d3f34ff4289c1c694d3ed4f971f05a5a8accdb283de04c9ce728bc4"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.16/rfabricd_0.2.16_linux_amd64.tar.gz"
      sha256 "7c6315602d11eed3bfc163c3339f88d77f42807af20b7583d37cbedae7892bf4"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
