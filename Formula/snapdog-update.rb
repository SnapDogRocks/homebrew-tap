class SnapdogUpdate < Formula
  desc "Firmware update client for SnapDog OS"
  homepage "https://github.com/SnapDogRocks/snapdog-os"
  license "GPL-3.0-only"
  # The old tap used the OS release number (v0.16.6) for updater
  # archives.  Scheme 1 explicitly starts the independent updater
  # version stream (0.4.2) and must remain on all future formulas.
  version_scheme 1

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/SnapDogRocks/snapdog-os/releases/download/snapdog-update-v0.5.1/snapdog-update-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "35d2a8ccb9470492989600e53d2593e20bee3e1364f29e748e12adccebf98bcd"
    else
      url "https://github.com/SnapDogRocks/snapdog-os/releases/download/snapdog-update-v0.5.1/snapdog-update-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "0d53e79368133b01f9263094803f7bdb9771628c4cf75629e72cd644fef468d0"
    end
  end

  def install
    bin.install "snapdog-update"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdog-update --version")
  end
end
