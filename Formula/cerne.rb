class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.20.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.5/cerne_v0.20.5_darwin_arm64"
      sha256 "f1bf1b76c8f6e7b69a0863c5e15e00f5d42fbd922545677d2bf75c9dfa242f71"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.5/cerne_v0.20.5_darwin_amd64"
      sha256 "6da4c17c715c3f58b35e28acbfc15da72708936b8c5f73a63ca3ef10e9bd1ece"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.5/cerne_v0.20.5_linux_arm64"
      sha256 "2375c14b51c2a060187db60de682c32b641c7e96a9adb00a2d1ab8c36318f0bf"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.20.5/cerne_v0.20.5_linux_amd64"
      sha256 "4d6e497debc539ddb29bb813d209b2ccc058f9737d1e6a9f04488f4a424b0bb3"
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
