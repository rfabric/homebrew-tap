class Rfabricd < Formula
  desc "Bridges a robot to the rFabric platform, with interactive media and teleoperation"
  homepage "https://rfabric.io"
  version "0.2.18"
  license "Apache-2.0"
  depends_on "gstreamer"
  on_macos do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd_0.2.18_darwin_arm64.tar.gz"
      sha256 "755787cbc07e0245ceba6f15c5c70f89b8631933014c34ade4036b4dbbd0f233"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd_0.2.18_darwin_amd64.tar.gz"
      sha256 "90adc5c23295ed8c24723e6abec670ba10b0fc756fc134294e8dea1d5e71f9d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd_0.2.18_linux_arm64.tar.gz"
      sha256 "ef001ac4876cbfa01e2feac932d474b958beaefe999683ee831500b53fb7905a"
    end
    on_intel do
      url "https://github.com/rfabric/rfabricd/releases/download/v0.2.18/rfabricd_0.2.18_linux_amd64.tar.gz"
      sha256 "ff82af30e11429224e8a1453aee9fd6d5981df95d1071dacf661a57f06b83a8e"
    end
  end

  def install
    bin.install "rfabricd"
  end

  test do
    system "#{bin}/rfabricd", "version"
  end
end
