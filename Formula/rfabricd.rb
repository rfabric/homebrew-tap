class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.14"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd_0.2.14_darwin_arm64.tar.gz"
      sha256 "6aa94bdd64947b7898cb26f4b0e960423c00e70e3ce9b08c40d5271ef2790dd0"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd_0.2.14_darwin_amd64.tar.gz"
      sha256 "46dba1f95df1b4667383ec957e628bda8a3618bf0f07a5283a771c66eb78428c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd_0.2.14_linux_arm64.tar.gz"
      sha256 "a44bdeeb453fa838e25acaf1d731a4780a6e8085f4eaa38361bf79af3ac5f68a"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.14/rfabricd_0.2.14_linux_amd64.tar.gz"
      sha256 "c664f31241cabe5b14155bc11f887ec9e3596084fedf9aa12b81d0df12f7d4a0"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
