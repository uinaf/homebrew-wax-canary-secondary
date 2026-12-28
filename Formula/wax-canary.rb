class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.5.0/wax-canary-0.5.0-macos-arm64.tar.gz"
  sha256 "dbc0c39399067eaa7368eb9579be3c402adcd2c6dfb12160e7f67d759958b8f8"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.5.0/wax-canary-0.5.0-linux-arm64.tar.gz"
      sha256 "3f905ec18bd042acb0b61092034c46991dbd9441431a7fe41695ce65c8e2483e"
    end
    on_intel do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.5.0/wax-canary-0.5.0-linux-x64.tar.gz"
      sha256 "d2f5f1c827abbd88f547eb9e4aa098f8f2565e94c62b33e7c60eee9f8a1fc1f6"
    end
  end

  def install
    bin.install "wax-canary"
  end

  test do
    assert_equal "wax-canary #{version}", shell_output("#{bin}/wax-canary --version").strip
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/wax-canary --version --json")).fetch("version")
  end
end
