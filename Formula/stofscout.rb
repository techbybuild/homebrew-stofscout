class Stofscout < Formula
  desc "Query Dutch robot vacuum prices, specifications, and parts from Stofscout"
  homepage "https://stofscout.nl/developers/cli"
  url "https://github.com/techbybuild/homebrew-stofscout/releases/download/v1.0.3/stofscout-cli-1.0.3.tgz"
  sha256 "e1210c955645e6b030f4db0ee29e2e77faa4c352fc72a54b698649c326ea6683"

  depends_on "node"

  def install
    bin.install "stofscout.mjs" => "stofscout"
  end

  test do
    assert_match "stofscout [--sandbox]", shell_output("#{bin}/stofscout --help")
  end
end
