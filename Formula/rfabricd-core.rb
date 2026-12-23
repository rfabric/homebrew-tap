class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.31"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.31/rfabricd-core_0.2.31_darwin_arm64.tar.gz"
    sha256 "f2530d7df55cddd3f93c6420520a386053a5129ce0d13620d937d6dce3e38199"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.31/rfabricd-core_0.2.31_linux_arm64.tar.gz"
      sha256 "b9ea2270e2aebf6a4d578360a4481ed76c035ca919b2a26c27f938eebd9ff7f3"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.31/rfabricd-core_0.2.31_linux_amd64.tar.gz"
      sha256 "1fa1db696d578f433865867aabebf76fec9f3e1423b02538362bc9c15da785cc"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
