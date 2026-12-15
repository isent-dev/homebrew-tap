# Homebrew formula for the isent CLI, for the isent-dev/homebrew-tap repository (Formula/isent.rb).
#
# The archives are attached to the GitHub release v1.3.0 of isent-dev/isent-cli.
class Isent < Formula
  desc "Command-line interface for the isent email API"
  homepage "https://isent.dev/docs"
  version "1.3.0"
  license "MIT"

  base = "https://github.com/isent-dev/isent-cli/releases/download/v1.3.0"

  on_macos do
    on_arm do
      url "#{base}/isent-1.3.0-darwin-arm64.tar.gz"
      sha256 "6daeac4f453983484abeaa86735fcfae1b20d93be60032090d37038dc4b8e88b"
    end
    on_intel do
      url "#{base}/isent-1.3.0-darwin-x64.tar.gz"
      sha256 "61fd8b2430b88982ce93a1d9ae9b34e581cecae21f06de5f9ce2765ce343033c"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/isent-1.3.0-linux-arm64.tar.gz"
      sha256 "34698ace10c702546233f569cbf6c16d1f4909286f3fd1dffcd4e5d529b7590a"
    end
    on_intel do
      url "#{base}/isent-1.3.0-linux-x64.tar.gz"
      sha256 "0aede795261311393bd7e1c6fda55fcc53767197f462d6c65cdf3b114813eeda"
    end
  end

  def install
    bin.install "isent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/isent --version")
    # Without a key, commands that need one exit 3.
    output = shell_output("ISENT_CONFIG_DIR=#{testpath} ISENT_CREDENTIAL_STORE=file #{bin}/isent emails list 2>&1", 3)
    assert_match "Not logged in", output
  end
end
