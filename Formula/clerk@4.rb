class ClerkAT4 < Formula
  desc "Command-line interface for Clerk"
  homepage "https://clerk.com"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.5.0/homebrew-clerk-darwin-arm64.tar.gz"
      sha256 "ba59f0045cfd5372bb24f0ff2cedee16c8595c2892fa91a5df23a2067c3b24dc"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.5.0/homebrew-clerk-darwin-x64.tar.gz"
      sha256 "44062874ef63e86bbf0fdedb4a5f516423e8099226cddd7d9060b49055a4224f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.5.0/homebrew-clerk-linux-arm64.tar.gz"
      sha256 "e75c8e50f4606b598eb9350336dc72dc72f35450cdfbd0f767f2c95387ce9624"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.5.0/homebrew-clerk-linux-x64.tar.gz"
      sha256 "2b0c72fa0ace28c0f32422a2a5d6e581a737cd15ae946c23366135b30f8c8565"
    end
  end

  def install
    bin.install "clerk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clerk --version")
  end
end
