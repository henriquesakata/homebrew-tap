class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.25.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.25.0/cerne_v0.25.0_darwin_arm64"
      sha256 "ec9ff23eed3a41fb793824fb272d352bf78d08d818334047215822eb6e7e5dba"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.25.0/cerne_v0.25.0_darwin_amd64"
      sha256 "a8f069d3c870f19538e21c77ef9db4c9b6f1de9c512cb33ab8bbddd515e9196d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.25.0/cerne_v0.25.0_linux_arm64"
      sha256 "24a47c6c5f74dddaea56d194c77d9da292ff6794f3ca2d65f3f755a278c4818c"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.25.0/cerne_v0.25.0_linux_amd64"
      sha256 "9752bc9368f66d57ca8d821087f5916b2a9495474963aefd522ad5d9662bfe17"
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
