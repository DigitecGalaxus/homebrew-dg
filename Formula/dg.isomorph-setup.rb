class DgIsomorphSetup < Formula
  desc "Set up the isomorph frontend monorepo on macOS"
  homepage "https://github.com/DigitecGalaxus/homebrew-dg"
  url "https://github.com/DigitecGalaxus/homebrew-dg/releases/download/isomorph-setup-2026.12.07.070626/isomorph-setup-2026.12.07.070626.tar.gz"
  sha256 "84ff027a6930301927a1de056b8b5a43c7522fdaa38d6bb40f180b1e07de1395"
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
