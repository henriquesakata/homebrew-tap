class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.24.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.0/cerne_v0.24.0_darwin_arm64"
      sha256 "16c28da610053db423e16606ea5486e216e9a1b852ed68381e4b089c020031d0"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.0/cerne_v0.24.0_darwin_amd64"
      sha256 "54bfefb43002cba51551cfcb7eb80d94ca20fd050180cb8c9f5a101bc96add8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.0/cerne_v0.24.0_linux_arm64"
      sha256 "37eba16696cd986d3c154689668b6b5f61a8ea1d12e4da8800aa840d703af826"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.0/cerne_v0.24.0_linux_amd64"
      sha256 "94293bdcc8919c1bf0626b0b7fd06f416633999dd7cb37002bf409cfced2f811"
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
