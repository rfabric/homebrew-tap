class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.28"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.28/rfabricd-core_0.2.28_darwin_arm64.tar.gz"
    sha256 "b6634e9c6a9946e2dcce36dfa1d1f99611a6386139ae30369f2b5771c7e16309"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.28/rfabricd-core_0.2.28_linux_arm64.tar.gz"
      sha256 "ce863dffcba7d37b60c1b60c2b14cc1b0f325cab5e60a512dfc6d8551cd12e66"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.28/rfabricd-core_0.2.28_linux_amd64.tar.gz"
      sha256 "0b27329d9e36339af4fe1bbe14903112ec5095551dfa9085150a6447b6585326"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
