class ClerkAT4 < Formula
  desc "Command-line interface for Clerk"
  homepage "https://clerk.com"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.6.0/homebrew-clerk-darwin-arm64.tar.gz"
      sha256 "df724417ece5ad39fc47a13ba130f7f2ad677043535bde6ee2780e9f8b94276c"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.6.0/homebrew-clerk-darwin-x64.tar.gz"
      sha256 "59f4d500a4c93140ff90675231ebd544ef9882df2fbab12450d21e7050cf338c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clerk/cli/releases/download/v4.6.0/homebrew-clerk-linux-arm64.tar.gz"
      sha256 "beabdbb33f1fb8459e77676441fcd304b25b93786e3bbdd77b7b40bda9df2688"
    end
    on_intel do
      url "https://github.com/clerk/cli/releases/download/v4.6.0/homebrew-clerk-linux-x64.tar.gz"
      sha256 "c9f39e1b410eaee18d946649280d335a0de51d9a7726ed5a4769cd9ae352b53a"
    end
  end

  def install
    bin.install "clerk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clerk --version")
  end
end
