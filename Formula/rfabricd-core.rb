class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd-core_0.2.17_darwin_arm64.tar.gz"
      sha256 "f409f343698c0572666f01500140d5a58c0be2c8b9b8851e262904b62df8e97b"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd-core_0.2.17_darwin_amd64.tar.gz"
      sha256 "bb74520c73aff069f65fbcd345b22a0aba8fee312913a38f8138d0f6fa822ade"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd-core_0.2.17_linux_arm64.tar.gz"
      sha256 "0e9f36cc7828713961f5cb405d7163d59c93dfd28e7838b73859d40897f64356"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.17/rfabricd-core_0.2.17_linux_amd64.tar.gz"
      sha256 "a352c345ce7d21c60d8e8d2a79e735086867509d93fcccf7a694fec6cc38aba5"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
