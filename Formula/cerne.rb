class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.3/cerne_v0.17.3_darwin_arm64"
      sha256 "1463f34e1c2828ba9da6cd43ec888321c11e3137237658013cfe4e51d77411f6"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.3/cerne_v0.17.3_darwin_amd64"
      sha256 "551702b777b978fe33f12305481c0b88cd299722631b370749b0b1c2b99389a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.3/cerne_v0.17.3_linux_arm64"
      sha256 "2480bf1105e325047127cf5cd27e42b80e8a821c976c0a163e7e2ab368d6df37"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.3/cerne_v0.17.3_linux_amd64"
      sha256 "934199047a755160341ea569a60fc8a41094dbacc8c977184f36bc7ec4d14794"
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
