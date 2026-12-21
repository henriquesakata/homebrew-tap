class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.6/cerne_v0.20.6_darwin_arm64"
      sha256 "57f5e0b91d026d7b735319250d727571c16786f8df892d148e9c977bceb773f0"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.6/cerne_v0.20.6_darwin_amd64"
      sha256 "9440c13660b25a7bd8963fa4d8ff13c24ac92175d646388c2f22be37f5bed149"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.6/cerne_v0.20.6_linux_arm64"
      sha256 "41efd1b8adb08c01a71f4bcd8bde181a3ba07b2a446b4710d63a64021e9a6ffe"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.6/cerne_v0.20.6_linux_amd64"
      sha256 "774ad6a9ab4583040ee76af6e2f9c138efd2f4f9fe0e8bcab10fe2c20f220457"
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
