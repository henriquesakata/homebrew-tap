class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.4/cerne_v0.17.4_darwin_arm64"
      sha256 "326d08dc2ee0850f845901c9885a51a18e80b522c2e8a59c9a226dc96f50bd59"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.4/cerne_v0.17.4_darwin_amd64"
      sha256 "9c926cfe171b91e1a23cfaec841bb41a49d2223278ec93866d78c7f9853e0911"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.4/cerne_v0.17.4_linux_arm64"
      sha256 "01b86ac12022afa0789d3079642b62673fee896977248f2c479d8e6f215b20ae"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.4/cerne_v0.17.4_linux_amd64"
      sha256 "b508ddaacb189ab3042d19b29b43c6b885004ccc14cddd616f867a88c9253480"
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
