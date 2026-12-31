class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.33"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rfabric/rfabricd/releases/download/v0.2.33/rfabricd-core_0.2.33_darwin_arm64.tar.gz"
    sha256 "ce59bccc293559e860abe9771080a568ada4c2b5a668b9e7df4632719f1c6b2f"
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.33/rfabricd-core_0.2.33_linux_arm64.tar.gz"
      sha256 "b4626ced67afd478efab4523e4971a01202348f3f2cffaf312e4b2615bac682c"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.33/rfabricd-core_0.2.33_linux_amd64.tar.gz"
      sha256 "b536cfa02bd7b6b630d775c43292670c445d13d5e778782f33ef937faff16761"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
