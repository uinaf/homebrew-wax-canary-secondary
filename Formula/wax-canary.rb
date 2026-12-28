class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.6.0/wax-canary-0.6.0-macos-arm64.tar.gz"
  sha256 "d0a80e9b66b629a9a1f3d5036287514a4204a94ae0c8fa2cc67b2d0a021e6892"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.6.0/wax-canary-0.6.0-linux-arm64.tar.gz"
      sha256 "89203cdcea322ee8bc105f550f92bc2cfc886f83eaac3801908f6784350310f6"
    end
    on_intel do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.6.0/wax-canary-0.6.0-linux-x64.tar.gz"
      sha256 "7dfb36b6e5c3c27917bef28362a99e12b9dc9ebff22be5b325e5c5c204ad09c6"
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
