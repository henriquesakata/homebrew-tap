class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.23.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.0/cerne_v0.23.0_darwin_arm64"
      sha256 "88f59362e87f512e51a99628e71a049e1dc92ce3301a73b0704d4cd844d71e18"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.0/cerne_v0.23.0_darwin_amd64"
      sha256 "e779cc8ecc8d2a5c244d11c05205def6366ae24b1f2578dd2d995fc21792fc7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.0/cerne_v0.23.0_linux_arm64"
      sha256 "1e072356d09fba5882ced17aa897fcf69cfe349d01d995c6a855a2ab3998320e"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.0/cerne_v0.23.0_linux_amd64"
      sha256 "8c1fc690bbaf2926fc534b77f514307058160bdfc4d545de0a29d1a8ceb29b71"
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
