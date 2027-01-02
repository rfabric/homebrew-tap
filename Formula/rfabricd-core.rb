class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.34"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.34/rfabricd-core_0.2.34_darwin_arm64.tar.gz"
    sha256 "48162c6ed306df981cf52689cc5d5e987e6e5096129723dd643c9a5cff96b998"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.34/rfabricd-core_0.2.34_linux_arm64.tar.gz"
      sha256 "254d79451b560586858d15c640f4b356f4ac0c9b077f2277bed16ccb954bfb05"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.34/rfabricd-core_0.2.34_linux_amd64.tar.gz"
      sha256 "c92950e2004578311909aa7b561a0eaaae29356f97175e54a9ce1b56e51a1b19"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
