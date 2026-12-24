class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.21.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.2/cerne_v0.21.2_darwin_arm64"
      sha256 "ae30f3cc8c499b9a2abb24f1a0bc34de5602bab394717f7ec2e486669fd9eec4"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.2/cerne_v0.21.2_darwin_amd64"
      sha256 "ef4be89c98d0b478f3e6a2bf63e2fb49376eae5083fc06e9dc23aedb78a345f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.2/cerne_v0.21.2_linux_arm64"
      sha256 "ce89ecc9b1a5f4140287c2aecc8c94264d3365ee08f4ed3492f560cf4844b3af"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.2/cerne_v0.21.2_linux_amd64"
      sha256 "34921fd562e33f1358ff67a2fade0c1b2ffbd0508180f5c41904428a9cc61b70"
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
