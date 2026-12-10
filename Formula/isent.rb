# Homebrew formula for the isent CLI, for the isent-dev/homebrew-tap repository (Formula/isent.rb).
#
# The archives are attached to the GitHub release v1.0.0 of isent-dev/isent-cli.
class Isent < Formula
  desc "Command-line interface for the isent email API"
  homepage "https://isent.dev/docs"
  version "1.0.0"
  license "MIT"

  base = "https://github.com/isent-dev/isent-cli/releases/download/v1.0.0"

  on_macos do
    on_arm do
      url "#{base}/isent-1.0.0-darwin-arm64.tar.gz"
      sha256 "12519a08a1e28abf4f8cdc5986b57de83558d9cc922ebfbc49d6af0264bc57d7"
    end
    on_intel do
      url "#{base}/isent-1.0.0-darwin-x64.tar.gz"
      sha256 "d8d599405eaa2e8d871040287017414a9f61a0577a9ba5be810bddf25c834b1c"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/isent-1.0.0-linux-arm64.tar.gz"
      sha256 "a49d43714e25842f36948c6f7ef434df1de82b43ed1e78b980063c85c4f70c01"
    end
    on_intel do
      url "#{base}/isent-1.0.0-linux-x64.tar.gz"
      sha256 "d2c1449018cad4560cf365e3881401fc4f9d9ed728d8431f7899a8a15caadc54"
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
