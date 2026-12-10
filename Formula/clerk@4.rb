class ClerkAT4 < Formula
  desc "Command-line interface for Clerk"
  homepage "https://clerk.com"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.7.0/homebrew-clerk-darwin-arm64.tar.gz"
      sha256 "9bd4058c0f4fd7fff74f2b1f2b83577023a111215a51e0bf7ffa89e7c2498467"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.7.0/homebrew-clerk-darwin-x64.tar.gz"
      sha256 "e693c69c886dcfc1546b148b430bc6a18c7f197e13b79ccef32a02b64c333710"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.7.0/homebrew-clerk-linux-arm64.tar.gz"
      sha256 "51cb2d9d8bd4e543b63db164aac3bc59740a0b23791ad170fc3b929a33efa070"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.7.0/homebrew-clerk-linux-x64.tar.gz"
      sha256 "86ffb0cf14f3788413de6f7e12ce3ed54c0cc5639e6769a17f7704f4f2dc667b"
    end
  end

  def install
    bin.install "clerk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clerk --version")
  end
end
