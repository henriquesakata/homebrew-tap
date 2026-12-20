class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.4/cerne_v0.20.4_darwin_arm64"
      sha256 "a12183e0d1f3f0f4488ecfacea27019ae21caa2fd897c084eb878042c19f8332"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.4/cerne_v0.20.4_darwin_amd64"
      sha256 "9c2bf00c2452e5bad79e1cda62d66f639b09d826549e649facc156ad2bbfbc8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.4/cerne_v0.20.4_linux_arm64"
      sha256 "be6b420a2fa4ce0238ac159ab130c1978e46c7d34e8584c662393072ab38e6b0"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.4/cerne_v0.20.4_linux_amd64"
      sha256 "74c8e400503caf5502214a96a2d769644d25bad3131d8ab15edfafbb8ba3c241"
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
