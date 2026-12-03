class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.2/cerne_v0.17.2_darwin_arm64"
      sha256 "d52c106475b117e0b58484620c2e426176543a54117269be4694df6d5980fe79"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.2/cerne_v0.17.2_darwin_amd64"
      sha256 "e4ba7b00737fe2b2ac46724f42472a17d150c4c83c19c1dafee02a4862779152"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.2/cerne_v0.17.2_linux_arm64"
      sha256 "e39efa8e6492ea124c94f3d0af405fcc98a6c480605e1d85aebfb0a6489f9c43"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.2/cerne_v0.17.2_linux_amd64"
      sha256 "eef9f5f840cba1447221c82700a177126ef884631667d7dafcca25813e8f5715"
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
