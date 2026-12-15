# Homebrew formula for the isent CLI, for the isent-dev/homebrew-tap repository (Formula/isent.rb).
#
# The archives are attached to the GitHub release v1.4.0 of isent-dev/isent-cli.
class Isent < Formula
  desc "Command-line interface for the isent email API"
  homepage "https://isent.dev/docs"
  version "1.4.0"
  license "MIT"

  base = "https://github.com/isent-dev/isent-cli/releases/download/v1.4.0"

  on_macos do
    on_arm do
      url "#{base}/isent-1.4.0-darwin-arm64.tar.gz"
      sha256 "8d62f050a733eae735e9fbbe206728166ce236dfb3c2a689e57523d21162229e"
    end
    on_intel do
      url "#{base}/isent-1.4.0-darwin-x64.tar.gz"
      sha256 "db6b91bd1a5ac9a2e1aa318580ecacc216d28a69a719fd4bcdb021bc6368d5f2"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/isent-1.4.0-linux-arm64.tar.gz"
      sha256 "1a0bd941dca0dad13c213c360f38ba86cdced572c1fe3a431db4c81924e1a036"
    end
    on_intel do
      url "#{base}/isent-1.4.0-linux-x64.tar.gz"
      sha256 "3adae5ab4e57644b4f2a116c7bf2bc061685874ffd7f6bb282a4d3537ca68a66"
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
