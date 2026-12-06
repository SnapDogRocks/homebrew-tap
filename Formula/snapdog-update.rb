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
      url "https://github.com/SnapDogRocks/snapdog-os/releases/download/snapdog-update-v0.5.0/snapdog-update-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "9df5759335e8fc4b0fb3cadb26875315474c5422f51be9587a5025614f86380c"
    else
      url "https://github.com/SnapDogRocks/snapdog-os/releases/download/snapdog-update-v0.5.0/snapdog-update-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "04677074e792e32447fd60e3271c5c0cedfd0dd65856d29c37f67b1981763d5a"
    end
  end

  def install
    bin.install "snapdog-update"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdog-update --version")
  end
end
