class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.19.0/cerne_v0.19.0_darwin_arm64"
      sha256 "f79c72ac71d1e659baea530d2d13b21cf162577c01756f5918346cd5e359985d"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.19.0/cerne_v0.19.0_darwin_amd64"
      sha256 "e685db4ccc04b81d6ae98037bb52d9ca65d73a91c193375e880a3ae9801ff18f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.19.0/cerne_v0.19.0_linux_arm64"
      sha256 "fe9de56cdaa44a137571aa60110c50049836ecef317b316f0dad80a68eeed5c4"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.19.0/cerne_v0.19.0_linux_amd64"
      sha256 "0adc96ebffe2c45be253ef6ae5585dcfb703c1f66d64976ceccdd9537fbe148a"
    end
  end

  def install
    bin.install Dir["cerne_*"].first => "cerne"
  end

  test do
    # cerne --version prints the full version; the MAJOR.MINOR match also accepts binaries before 0.14.1 (exact check: release.yml brew-check).
    assert_match "cerne #{version.major_minor}", shell_output("#{bin}/cerne --version")
  end
end
