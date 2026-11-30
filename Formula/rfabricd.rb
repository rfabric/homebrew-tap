class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.15"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd_0.2.15_darwin_arm64.tar.gz"
      sha256 "85d81c6f7fffe0947ba47b868240222369f23842eed7cb19c7a35b8ae9a0aa5f"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd_0.2.15_darwin_amd64.tar.gz"
      sha256 "fd424875e080998144961f73ec3f1fe27d6438330945162cd04c3c246df535dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd_0.2.15_linux_arm64.tar.gz"
      sha256 "6ef08a5014531e727c26382e4d591672fd28e555dc1298e21e1ce01036b5c8d0"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.15/rfabricd_0.2.15_linux_amd64.tar.gz"
      sha256 "428db053bd9c891e734c2cd22abc883c1dd3715c4b1afd71a798a11235e146d2"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
