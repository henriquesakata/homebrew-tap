class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.0/cerne_v0.18.0_darwin_arm64"
      sha256 "b996914e42d091a2c3e28de407b82955406c3b66aeb55ff76de6b8a5caa0fc7c"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.0/cerne_v0.18.0_darwin_amd64"
      sha256 "acab46fcfc9ff6355512bda584e86a3f20273af2cae703f15b0b03d96ad3b246"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.0/cerne_v0.18.0_linux_arm64"
      sha256 "9c208404789dc1550f31b0868d553c7590535c427caac7152693a3244716e76e"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.18.0/cerne_v0.18.0_linux_amd64"
      sha256 "4721f6ed610081bb335b9a10be7f0302f49eb4d9a6576b8f08b2e69e95342541"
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
