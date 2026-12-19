class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.1/cerne_v0.20.1_darwin_arm64"
      sha256 "5de97eb0c1f16711c91b9e38a7088e1fea0c399def2dce4cb52e1801df3e5f6d"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.1/cerne_v0.20.1_darwin_amd64"
      sha256 "402f1f463e6e6973ea22d2139051dc70bd8b852de1ca34e3b699bb9f533b8f40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.1/cerne_v0.20.1_linux_arm64"
      sha256 "29ee6957d5263b8e64b703fd57d5c0d0ff51d81b4a5c528014a637c256b5e71e"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.1/cerne_v0.20.1_linux_amd64"
      sha256 "77b075c462584742c16c70479c3eb991ae1e991d2ccadf5f3f852331aeae42ab"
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
