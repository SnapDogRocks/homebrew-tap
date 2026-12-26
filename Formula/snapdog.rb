class Snapdog < Formula
  desc "Multi-zone audio controller with AirPlay, Snapcast, MQTT, and KNX"
  homepage "https://github.com/SnapDogRocks/snapdog"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/SnapDogRocks/snapdog/releases/download/v0.38.1/snapdog-v0.38.1-x86_64-apple-darwin.tar.gz"
      sha256 "323c05437fdedc1c3ac10f68c8cd14d667cd481afc853f4e0b0d1f02702e537c"
    else
      url "https://github.com/SnapDogRocks/snapdog/releases/download/v0.38.1/snapdog-v0.38.1-aarch64-apple-darwin.tar.gz"
      sha256 "5e271123d4c095ce7e6804822194159c08974080dd1d28a8ec642c4bfc7175cd"
    end
  end

  def install
    bin.install "snapdog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdog --version")
  end
end
