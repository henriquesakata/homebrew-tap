class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.18.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.1/cerne_v0.18.1_darwin_arm64"
      sha256 "40eecfb24da64384c362511e0941ed102f2c838520565c0a849245257f6b78ce"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.1/cerne_v0.18.1_darwin_amd64"
      sha256 "0052e371548396e0304819f3d1a32ef6f746de6a5158ef5f41d64d8d15d10176"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.1/cerne_v0.18.1_linux_arm64"
      sha256 "5df27cf2db59fba5d8044e4612ebf4a3d42f01a30da4a06faec4753effb5f7e0"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.1/cerne_v0.18.1_linux_amd64"
      sha256 "9abdd3879784b817478c80e9301191bbade492f221fd18bf3b50e8416beebc9e"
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
