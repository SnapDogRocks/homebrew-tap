class Snapdog < Formula
  desc "Multi-zone audio controller with AirPlay, Snapcast, MQTT, and KNX"
  homepage "https://github.com/SnapDogRocks/snapdog"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/SnapDogRocks/snapdog/releases/download/v0.38.2/snapdog-v0.38.2-x86_64-apple-darwin.tar.gz"
      sha256 "3e0b96e9967ddbbce1a209fe5b879a5e588216e663b766e31289f04eb5b3a49d"
    else
      url "https://github.com/SnapDogRocks/snapdog/releases/download/v0.38.2/snapdog-v0.38.2-aarch64-apple-darwin.tar.gz"
      sha256 "81914e13754c99a37609c6a494d45cbb2ebeb73f504f49999e6c64fd6fbd6b77"
    end
  end

  def install
    bin.install "snapdog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdog --version")
  end
end
