class IsomorphSetup < Formula
  desc "Set up the isomorph frontend monorepo on macOS"
  homepage "https://github.com/DigitecGalaxus/homebrew-dg"
  url "https://github.com/DigitecGalaxus/homebrew-dg/releases/download/isomorph-setup-2026.12.01.172338/isomorph-setup-2026.12.01.172338.tar.gz"
  sha256 "e96db15850dbee5294fe91413297d3bea14ee23d70e759616be5214f2a36f1d3"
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
