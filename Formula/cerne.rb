class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.3/cerne_v0.20.3_darwin_arm64"
      sha256 "c6fdc41af04198374a56021684fcf6275cb32871c1baaed6e2487330c159f681"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.3/cerne_v0.20.3_darwin_amd64"
      sha256 "4b6654de0b88fcf14071088902aa4f03c9779477764dc9affbdd3a70697ee5d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.3/cerne_v0.20.3_linux_arm64"
      sha256 "30d00d17678c4b3324119af3f9eab51f335e2e4dfc23ccdb70a10e603f57fece"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.3/cerne_v0.20.3_linux_amd64"
      sha256 "cd3bae5a8618925dbc398233fa327bc958c0c8627021901d8e9b9132b0bc7487"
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
