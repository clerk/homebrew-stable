class ClerkAT4 < Formula
  desc "Command-line interface for Clerk"
  homepage "https://clerk.com"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.7.1/homebrew-clerk-darwin-arm64.tar.gz"
      sha256 "d2b19a02774678643d15d8aab8564ff17129356a6499a3627945e065cd8c32cc"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.7.1/homebrew-clerk-darwin-x64.tar.gz"
      sha256 "dfbeacd926424e2421f71f6aa07755c45c126604c4f821639e4943c5e5fdcf8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.7.1/homebrew-clerk-linux-arm64.tar.gz"
      sha256 "675f45e98e19d280b0be944544dec78b2c4fc56c0e74b3ca8bdfde1dbbb66e92"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.7.1/homebrew-clerk-linux-x64.tar.gz"
      sha256 "0dfc36acf35d7e8ae8f6eaf785ce143ed82c6d2520cf9b6875d6050dca9d8c72"
    end
  end

  def install
    bin.install "clerk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clerk --version")
  end
end
