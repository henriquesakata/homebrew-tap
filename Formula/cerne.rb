class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.26.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.1/cerne_v0.26.1_darwin_arm64"
      sha256 "497e03f72a6266e9c4818c87f339c1fec6cf8f7ec5b06e579e5041766be196d8"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.1/cerne_v0.26.1_darwin_amd64"
      sha256 "cb8c7a5aa8f73d196d3a091b7d31e4a60b005c9689b9df3e789cd84ead449a1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.1/cerne_v0.26.1_linux_arm64"
      sha256 "f26603b1225f4784bdde3113dc6c475c300003d7bfd4cb4c283dd1f287069199"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.1/cerne_v0.26.1_linux_amd64"
      sha256 "5421a2bf986e1b77cb6ef04c46dad3660904566e7f4caa3c0ad0ac1eacf110d8"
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
