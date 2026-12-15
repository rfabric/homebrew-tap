class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.29"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.29/rfabricd-core_0.2.29_darwin_arm64.tar.gz"
    sha256 "d09cc254be681d62a79f7164d16faf638287224dc9a4ff8d8bcb5146eb355222"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.29/rfabricd-core_0.2.29_linux_arm64.tar.gz"
      sha256 "45a0981435fdb3ed0998ae5c699b620a0aa34c93248687e332d4d0d2a73754bc"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.29/rfabricd-core_0.2.29_linux_amd64.tar.gz"
      sha256 "3948746ba9f2789e479c47464938a19cb4d20188cd75d705ed1e24c10461b605"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
