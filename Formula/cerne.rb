class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.24.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.1/cerne_v0.24.1_darwin_arm64"
      sha256 "16fd9cbe91529644b2c10a4f36be3c76e983656813b9fd0d8d9e0fc4dd2d01e4"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.1/cerne_v0.24.1_darwin_amd64"
      sha256 "75f08dd731bdd8faa47eb4557b9894f18e0121c6e2c4c70c900049adc0ee76e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.1/cerne_v0.24.1_linux_arm64"
      sha256 "7a146250ddb9af21dfef3ee005682542fe3db04511a020824e64466260de28bc"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.24.1/cerne_v0.24.1_linux_amd64"
      sha256 "5ec31a0b765a87775f63e244daf004d56e7a9f8cd13eabf74e3a4ada590b6256"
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
