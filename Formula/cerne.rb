class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.0/cerne_v0.20.0_darwin_arm64"
      sha256 "1b8ec9d77f1a1ab4beb40bb3806b25b3bd0f3466cbf9a512e169b892ae2653b6"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.0/cerne_v0.20.0_darwin_amd64"
      sha256 "d48452da110a6b39590338b17b866fab34f2cb706174bc7d7401245302848327"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.0/cerne_v0.20.0_linux_arm64"
      sha256 "bca58fed0b0cc6261ad32505b3301324daa0d80a1aad0b5f3058f3ce3c9d702d"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.0/cerne_v0.20.0_linux_amd64"
      sha256 "b78c49357fbb03b72bb78e04df108f4a4178ab05c49e6965319a922089791d8e"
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
