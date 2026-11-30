class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.0/cerne_v0.17.0_darwin_arm64"
      sha256 "3b0de75c3bdd95db37799f0ce7699ee432b70eaa221816058d89839869697fd2"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.0/cerne_v0.17.0_darwin_amd64"
      sha256 "48eaf00d438c0dd76451228945e92fe56dbf134053a0dd56155bd99ca65770fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.0/cerne_v0.17.0_linux_arm64"
      sha256 "12de5865f93f1e998d7ec96d37df10b5b3f47edb932c476de72bcad338f9cd03"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.17.0/cerne_v0.17.0_linux_amd64"
      sha256 "94a7a489e92933262f4e97a48251cb2d523b67b038e26af08cac600660a08c7f"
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
