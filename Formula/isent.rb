# Homebrew formula for the isent CLI, for the isent-dev/homebrew-tap repository (Formula/isent.rb).
#
# The archives are attached to the GitHub release v1.1.0 of isent-dev/isent-cli.
class Isent < Formula
  desc "Command-line interface for the isent email API"
  homepage "https://isent.dev/docs"
  version "1.1.0"
  license "MIT"

  base = "https://github.com/isent-dev/isent-cli/releases/download/v1.1.0"

  on_macos do
    on_arm do
      url "#{base}/isent-1.1.0-darwin-arm64.tar.gz"
      sha256 "98a61e14c56af738c9649a3e7be9aac74502e0f07b3450cecba8dd35b35b380e"
    end
    on_intel do
      url "#{base}/isent-1.1.0-darwin-x64.tar.gz"
      sha256 "9a010185536481dee5296fc86a67639d6a1568eabbe89873d4f750ab92452a38"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/isent-1.1.0-linux-arm64.tar.gz"
      sha256 "1e85b38aa843135a4637723f172dd0233a1a28d43f3bbbf7788c96a5e62e9723"
    end
    on_intel do
      url "#{base}/isent-1.1.0-linux-x64.tar.gz"
      sha256 "7ca7812e1e512bb972e45037e6a536567dd2f4a16470aa84d1ac0cef91798537"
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
