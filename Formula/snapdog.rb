class Snapdog < Formula
  desc "Multi-zone audio controller with AirPlay, Snapcast, MQTT, and KNX"
  homepage "https://github.com/SnapDogRocks/snapdog"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/SnapDogRocks/snapdog/releases/download/v0.38.0/snapdog-v0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "5dba5bd5c3235caa6f82ca9fad9e519e959a80ae1dc06ecc11c93233553ae054"
    else
      url "https://github.com/SnapDogRocks/snapdog/releases/download/v0.38.0/snapdog-v0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "3fdbcd29172ba3b51d12c482247b810f834e2ef50a1f3c5caeb63feed6834bee"
    end
  end

  def install
    bin.install "snapdog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdog --version")
  end
end
