class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.5/cerne_v0.17.5_darwin_arm64"
      sha256 "32ebba0bbff7298784796a629977e7b4b950012dd44a62262626554c9c789fe6"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.5/cerne_v0.17.5_darwin_amd64"
      sha256 "5cae5b56ba5b0887f735dcc8c154a9b674ec809e85a506618189536cda11b755"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.5/cerne_v0.17.5_linux_arm64"
      sha256 "ec971fbd899accb30de5f5ced7d62d60ee6fe96ca03e41d973369f0876fb1a2d"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.5/cerne_v0.17.5_linux_amd64"
      sha256 "4794c30ce7519d75718f41703250c492cdf7823f04f9bc974891595b5067462f"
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
