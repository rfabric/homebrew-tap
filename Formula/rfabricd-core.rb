class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.25"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.25/rfabricd-core_0.2.25_darwin_arm64.tar.gz"
    sha256 "899ba25881a1a09075367f44ed7b1bd70d4b6a4d76b38c3cd15a5d8720491090"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.25/rfabricd-core_0.2.25_linux_arm64.tar.gz"
      sha256 "3e276138a73401a1dcf261c782d229ca54c2ea0118293b96d7ac6fbf7f74ea2c"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.25/rfabricd-core_0.2.25_linux_amd64.tar.gz"
      sha256 "80ff897af75c14b10aefceab0e51cf8c336f4dc5566fd50278a09e460d0d02b8"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
