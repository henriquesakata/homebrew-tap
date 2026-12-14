class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.18.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.2/cerne_v0.18.2_darwin_arm64"
      sha256 "1d143fac999a7329d9936679951475d59dd3d06a850a9bb358867c2272670807"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.2/cerne_v0.18.2_darwin_amd64"
      sha256 "4cb3a93fd6c089054dd57dd616e597a4a4e6e33ad634aefc0ae379bf598cec83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.2/cerne_v0.18.2_linux_arm64"
      sha256 "aa5bdea4f71d2801fcc4b8908b2074c8b1eb11df533942d3702ac54ead15092d"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.2/cerne_v0.18.2_linux_amd64"
      sha256 "00fae67303ef44887703c332e80022b707a266ceeba89297beeb6b9c4d785b47"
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
