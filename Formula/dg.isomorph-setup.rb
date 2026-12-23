class DgIsomorphSetup < Formula
  desc "Set up the isomorph frontend monorepo on macOS"
  homepage "https://github.com/DigitecGalaxus/homebrew-dg"
  url "https://github.com/DigitecGalaxus/homebrew-dg/releases/download/isomorph-setup-2026.12.23.091251/isomorph-setup-2026.12.23.091251.tar.gz"
  sha256 "bdf335917f2ed2f5d6ccf4b6ca8607d813fd78ec2a23ec3807a652c6aee6e31b"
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
