class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.6/cerne_v0.17.6_darwin_arm64"
      sha256 "0d450cc78569bf1ba12a7fdfff6d237e9aa9a13b44ca80d7012efb8e79f557e0"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.6/cerne_v0.17.6_darwin_amd64"
      sha256 "89d7f04c5c9e5d3ba637d857168803457a29d156aaaf6078f4f61126505e7aff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.6/cerne_v0.17.6_linux_arm64"
      sha256 "0578a6ad12f5db6c49dd5a955db80d748a5c0767230eba35300d6b484aa16f43"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.6/cerne_v0.17.6_linux_amd64"
      sha256 "64edd695533b43e6ade422e4de653f8367f814caeeafcd94a9eb8c4928b7d42a"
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
