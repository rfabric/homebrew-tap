class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.22"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd_0.2.22_darwin_arm64.tar.gz"
      sha256 "9549683cd9b19357a3e2f20094d6ce3ea9655b3fdb9da90477781122a69eb6da"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd_0.2.22_darwin_amd64.tar.gz"
      sha256 "d9df8aae4ed15f43a2ea8df5a7423f758d079df9dad5e0f52ec43f6fa670d049"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd_0.2.22_linux_arm64.tar.gz"
      sha256 "096fadd3115b63a008b7e57a5f63bddf1cf9bea88dedd5c8544f5a8f20ee9c08"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.22/rfabricd_0.2.22_linux_amd64.tar.gz"
      sha256 "2fc6e8ea1918ddb7026f56d4be94ed52967225730ff31f7de97a91cf4f4a7886"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
