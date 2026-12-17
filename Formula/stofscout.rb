class Stofscout < Formula
  desc "Compare Dutch robot and stick vacuum prices, specs and parts"
  homepage "https://stofscout.nl/developers/cli"
  url "https://github.com/techbybuild/homebrew-stofscout/releases/download/v1.1.0/stofscout-cli-1.1.0.tgz"
  sha256 "88246e139039f022cfd2d63a4fe58df551446b8f5d2b453958af62c4c5179133"

  depends_on "node"

  def install
    bin.install "stofscout.mjs" => "stofscout"
  end

  test do
    assert_match "stofscout [--sandbox]", shell_output("#{bin}/stofscout --help")
  end
end
