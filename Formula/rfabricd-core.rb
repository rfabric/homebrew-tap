class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd-core_0.2.15_darwin_arm64.tar.gz"
      sha256 "797c962c652008415c828fe99d54519edeb8d325f48417fa928aa490dfd4dadb"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd-core_0.2.15_darwin_amd64.tar.gz"
      sha256 "088e57fdb2702a84b692a7bac7d679b7303c2a71c7fc040878eb7a5452b52ea9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd-core_0.2.15_linux_arm64.tar.gz"
      sha256 "32283cac8cd26e83a7762337124c45ac006591462e58803454f63b4704f6e984"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd-core_0.2.15_linux_amd64.tar.gz"
      sha256 "5b24bc7342d50b0eb44a0d95ec7e78d7b45b58efff3416f52db26009e1f38f4a"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
