class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.2/cerne_v0.20.2_darwin_arm64"
      sha256 "f2f5291cc508073ea51d7435a0d577e3c02958b1313550cb840eb85172e1aa60"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.2/cerne_v0.20.2_darwin_amd64"
      sha256 "a027f24bc6410a0079dbac3c5b1e5ce583183901346cb69727038d7ec19b968b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.2/cerne_v0.20.2_linux_arm64"
      sha256 "33baa5cd6abdd880b160bbb7645c6200c33224d1c46b74b9c82f47205bebc4db"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.2/cerne_v0.20.2_linux_amd64"
      sha256 "633190a15b4108f3ce14757509c3f762c0999f4cb4a315f2bb5b5eed649d6267"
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
