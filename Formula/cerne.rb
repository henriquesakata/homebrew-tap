class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.22.0/cerne_v0.22.0_darwin_arm64"
      sha256 "b520a6d48eadcb8d78b9a171e91a350f196645e11f5ec76687b28a2543145def"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.22.0/cerne_v0.22.0_darwin_amd64"
      sha256 "0f5479293a8e30bfe3a44f18e490e43d50a8f589f09b504a40af3d80e29d2693"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.22.0/cerne_v0.22.0_linux_arm64"
      sha256 "368ec78b8d46fbde47a9fc9cb9671a14983db563c0de3a4533ada7f1e82a49b7"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.22.0/cerne_v0.22.0_linux_amd64"
      sha256 "f3b9f99437ea307f9ffdb9e9c89bc6966f9dafc2654c080165cd59d20bdaf579"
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
