# Homebrew formula for the isent CLI, for the isent-dev/homebrew-tap repository (Formula/isent.rb).
#
# The archives are attached to the GitHub release v1.1.1 of isent-dev/isent-cli.
class Isent < Formula
  desc "Command-line interface for the isent email API"
  homepage "https://isent.dev/docs"
  version "1.1.1"
  license "MIT"

  base = "https://github.com/isent-dev/isent-cli/releases/download/v1.1.1"

  on_macos do
    on_arm do
      url "#{base}/isent-1.1.1-darwin-arm64.tar.gz"
      sha256 "a7cdabb7769cedcd6d036a54cf95a13a659417b60e30ecf209deff747796dfd6"
    end
    on_intel do
      url "#{base}/isent-1.1.1-darwin-x64.tar.gz"
      sha256 "a17115c3ffd756bc062469fcac235d12b746514f5d80ec6ab9bf3b12a0619ace"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/isent-1.1.1-linux-arm64.tar.gz"
      sha256 "18f5d72c1a0f6af09ce8b832aba557451e876e9cb0934dd6c06146c9e6a73be0"
    end
    on_intel do
      url "#{base}/isent-1.1.1-linux-x64.tar.gz"
      sha256 "8a99dd1ca6907925333071690557621231e60733a3501e495a0e326cc8c1bebc"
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
