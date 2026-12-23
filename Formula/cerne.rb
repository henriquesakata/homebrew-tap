class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.21.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.1/cerne_v0.21.1_darwin_arm64"
      sha256 "172510c5605c59c0aee9aa3ea3413f683da1ee52239fc86b7f9c63957d815f7b"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.1/cerne_v0.21.1_darwin_amd64"
      sha256 "6618103c09c40e2ca30d7d35ac9ec05570da2b61ec9c770bd0ca7200c7db0683"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.1/cerne_v0.21.1_linux_arm64"
      sha256 "8ea50201a6b1ecd950c42f7063a610ae34fbf059f4b0678032dd4e7ea70999fb"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.21.1/cerne_v0.21.1_linux_amd64"
      sha256 "197b2ffbbd0f1fcfee20b101b1eccf5d83dd0d1ffd8af85456cc8fb71a002883"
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
