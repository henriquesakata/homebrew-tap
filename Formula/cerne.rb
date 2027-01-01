class Cerne < Formula
  desc "Living documentation for projects built with AI agents"
  homepage "https://github.com/henriquesakata/cerne"
  version "0.26.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.0/cerne_v0.26.0_darwin_arm64"
      sha256 "e1fb1778a54382ad0236e50429470e224fca44c137ad39714c272fdb08bc6600"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.0/cerne_v0.26.0_darwin_amd64"
      sha256 "5156e6b5960e18466b5caead3b69f4e64e1bb607590484582d0ea69cf0f5a677"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.0/cerne_v0.26.0_linux_arm64"
      sha256 "df4e1a2366037746fc45027fbc819e6de929468cef713154375b1d7ac2bb79c8"
    end
    on_intel do
      url "https://github.com/henriquesakata/cerne/releases/download/v0.26.0/cerne_v0.26.0_linux_amd64"
      sha256 "b987eb1b1bfc194c8818497f0871aa84a613ce3d25497b6c5cf70fd999f3ed18"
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
