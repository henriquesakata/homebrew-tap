class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.1/cerne_v0.17.1_darwin_arm64"
      sha256 "903db150e222dfe34400cd5fe6ae73b9bb0eca29cc9cfe638b298462be6d3cbc"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.1/cerne_v0.17.1_darwin_amd64"
      sha256 "e3397ae195e4ff785b573fa51147b1b9f13eb7c6919b041171160bae06fd503d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.1/cerne_v0.17.1_linux_arm64"
      sha256 "6dcf72ee84d967832728d90688a9d0eb40edd5bc57c88f9b28bbc1842cab84a6"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.1/cerne_v0.17.1_linux_amd64"
      sha256 "49519b7f0dc2b4b31596e80583d4858aa9f20fa1571adfd520d267987dff8a3e"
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
