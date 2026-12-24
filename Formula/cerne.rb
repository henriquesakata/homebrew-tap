class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.21.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.3/cerne_v0.21.3_darwin_arm64"
      sha256 "276891af0137267104d9f7fffddabb213602e678a6e196712cc1aba0ef4a9fab"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.3/cerne_v0.21.3_darwin_amd64"
      sha256 "c426a8f8e4f14f4f11cecff00776825b57c22ef11bdaedfce1a84a421cee42c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.3/cerne_v0.21.3_linux_arm64"
      sha256 "cd97266abb1da494ee3eedafa86aae8becfeaca822f2348b9a09fd205d0cc1f9"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.3/cerne_v0.21.3_linux_amd64"
      sha256 "2333b14743bb02a8d52034228efbb71ffbb3bf756f9015d6a8d12d8a2aefbfee"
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
