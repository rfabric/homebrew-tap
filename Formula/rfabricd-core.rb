class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd-core_0.2.20_darwin_arm64.tar.gz"
      sha256 "cd59295cb7fe7d79957aad86d93a59bef6f0c57ac2e07926614c18fc3e900941"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd-core_0.2.20_darwin_amd64.tar.gz"
      sha256 "307ae1cdb1503f2fc03be66f41a819ba2b5ce1d4e831e25fc1dc6529ce63c8ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd-core_0.2.20_linux_arm64.tar.gz"
      sha256 "c93474394f73e5d27c521becbca6c56c7d29ffa2de26afb414a3b0acf452afbd"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.20/rfabricd-core_0.2.20_linux_amd64.tar.gz"
      sha256 "a794a280db0e80b07866d59b9b0f9fb898abfe7052e225e949697f0ab72ccd0b"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
