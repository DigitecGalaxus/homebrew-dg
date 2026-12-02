class DgIsomorphSetup < Formula
  desc "Set up the isomorph frontend monorepo on macOS"
  homepage "https://github.com/DigitecGalaxus/homebrew-dg"
  url "https://github.com/DigitecGalaxus/homebrew-dg/releases/download/isomorph-setup-2026.12.02.072759/isomorph-setup-2026.12.02.072759.tar.gz"
  sha256 "4bb045e1ee05a49d0dfa1a96c0899b2bf55e8f469a69fd088ca44a32d2f81ace"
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
