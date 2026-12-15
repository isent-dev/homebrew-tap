# Homebrew formula for the isent CLI, for the isent-dev/homebrew-tap repository (Formula/isent.rb).
#
# The archives are attached to the GitHub release v1.2.0 of isent-dev/isent-cli.
class Isent < Formula
  desc "Command-line interface for the isent email API"
  homepage "https://isent.dev/docs"
  version "1.2.0"
  license "MIT"

  base = "https://github.com/isent-dev/isent-cli/releases/download/v1.2.0"

  on_macos do
    on_arm do
      url "#{base}/isent-1.2.0-darwin-arm64.tar.gz"
      sha256 "b804854a69b06c4fb7ad8fae781e776e2a98391a29080ffcfee1544ca5574f89"
    end
    on_intel do
      url "#{base}/isent-1.2.0-darwin-x64.tar.gz"
      sha256 "20f78edfa2c839c3f56949dd07ae333fc4fa2773fbe266520c6b92a0501dd47b"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/isent-1.2.0-linux-arm64.tar.gz"
      sha256 "e56a26eb73d506af8a6803b0d2d4969ca918fb26675c7524d300437c5f4ebcf1"
    end
    on_intel do
      url "#{base}/isent-1.2.0-linux-x64.tar.gz"
      sha256 "e607cf2ca997eb548002402c390a5674032f700bad7fe22560d866ec10a21c28"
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
