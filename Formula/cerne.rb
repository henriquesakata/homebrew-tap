class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.21.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.0/cerne_v0.21.0_darwin_arm64"
      sha256 "ee6a26cc4564320a46c9eb2be03c8926cf25f613b3dba05e03fb191217d1f6a9"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.0/cerne_v0.21.0_darwin_amd64"
      sha256 "76d0127e8700a6158a366be7db497ab621383e9226ce95d28cbb98c4cc461c98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.0/cerne_v0.21.0_linux_arm64"
      sha256 "a9b9882bdf8931d2de5854ac9cb5358321e07ae4d9da860b22f4dcd8bf7d6ef7"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.0/cerne_v0.21.0_linux_amd64"
      sha256 "935625e2902aadc8e208836fb8088bcd7764373a06808a050ee0f4d0011aed1a"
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
