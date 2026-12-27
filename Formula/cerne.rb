class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.23.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.1/cerne_v0.23.1_darwin_arm64"
      sha256 "16121e3a61911b50fb5b78c3508fb84bd0db9f190d28a05a0bf2d08c46fe26f4"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.1/cerne_v0.23.1_darwin_amd64"
      sha256 "a98b5f158db287f47b2f44ef14adcbecc752f09326dbb9d76a8d84666ea3b9a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.1/cerne_v0.23.1_linux_arm64"
      sha256 "b76e6eab667a20f1193fb5f6db9e214c0d71b0516f3a7a9122f4ef2fce5dbfc9"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.23.1/cerne_v0.23.1_linux_amd64"
      sha256 "cbf40ab35f9227268cf4c9e11ebd52b2e44cf4cf4b8643873061f8728778a4b1"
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
