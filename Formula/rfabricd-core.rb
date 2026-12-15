class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.26"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.26/rfabricd-core_0.2.26_darwin_arm64.tar.gz"
    sha256 "28bb0913a9c7a4ce6fa91de486fb7ba9592cb398df51c6bb24de03c67d5c4478"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.26/rfabricd-core_0.2.26_linux_arm64.tar.gz"
      sha256 "33a10a9b6f5db2e9dba6b8d3f1ec5b1c4e208fe6ded13c7088e07985bedb1d16"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.26/rfabricd-core_0.2.26_linux_amd64.tar.gz"
      sha256 "44a8b008f23767dd059f5161e99b0166a18c72495b94f2ab9dca066c42d6f322"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
