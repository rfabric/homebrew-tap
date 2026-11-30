class RfabricdCore < Formula
  desc "Bridges a robot to the rFabric platform; minimal build without interactive media"
  homepage "https://rfabric.io"
  version "0.2.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd-core_0.2.18_darwin_arm64.tar.gz"
      sha256 "763230e835aa68eb19859dbd7dc895bd1f7d56ecb4d7650f965ca9d6900037e4"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd-core_0.2.18_darwin_amd64.tar.gz"
      sha256 "517a88e80efc673fa2a4dc35af7be0b6aadae14ba8860c323e45996c2dc5d6d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd-core_0.2.18_linux_arm64.tar.gz"
      sha256 "a2b04bf866de1a23422da44912c2cb84a02bb9d3a8a1dc7dd89632a1c4945004"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd-core_0.2.18_linux_amd64.tar.gz"
      sha256 "cd801eea1e9228fce05d84e50695581ca87302262faf7210e1f678aae95565d5"
    end
  end

  def install
    bin.install "rfabricd-core"
  end

  test do
    system "#{bin}/rfabricd-core", "version"
  end
end
