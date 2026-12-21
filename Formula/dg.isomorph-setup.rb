class DgIsomorphSetup < Formula
  desc "Set up the isomorph frontend monorepo on macOS"
  homepage "https://github.com/DigitecGalaxus/homebrew-dg"
  url "https://github.com/DigitecGalaxus/homebrew-dg/releases/download/isomorph-setup-2026.12.21.124558/isomorph-setup-2026.12.21.124558.tar.gz"
  sha256 "2c01772111af0e3572157f142a04848fe8590dcba44549e826f196492869c722"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on "gh"
  depends_on :macos
  depends_on "node"
  depends_on "watchman"
  depends_on "yarn"

  def install
    bin.install "isomorph-setup"
  end

  def caveats
    "Run: isomorph-setup"
  end

  test do
    assert_match "Usage: isomorph-setup", shell_output("#{bin}/isomorph-setup --help")
  end
end
