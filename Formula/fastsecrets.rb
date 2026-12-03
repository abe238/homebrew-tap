# Homebrew formula for the tap repository abe238/homebrew-tap (Formula/fastsecrets.rb).
# This file is a template: the release workflow (scripts/render-formula.sh) fills in the
# version and the four sha256 placeholders from the release's SHA256SUMS and publishes
# the result. Install: brew install abe238/tap/fastsecrets
class Fastsecrets < Formula
  desc "Encrypted secrets for people and AI agents, with a millisecond read path"
  homepage "https://github.com/abe238/fastsecrets"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-apple-darwin.tar.gz"
      sha256 "a3eb987f97ba51cc64c96873f40506c5d2bdd45eb3b105b2c504b38218e7f5c7"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-apple-darwin.tar.gz"
      sha256 "0ece68ce58463c4bd6eeb324986f8bc39513979486c03b6230f02a369e67ac2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a1c1e96d6ba53cbc15ab1081e5faf4dde9dd4774d0a088cc55d55b8bf255c037"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d32b6e4e1d9131a29eb34e5bf292133d5a5fc5d7bd1125ad33455e95cafc075"
    end
  end

  depends_on "age"

  def install
    # The binary finds its helper scripts at <its own folder>/../libexec/fastsecrets.
    bin.install "bin/fastsecrets"
    (libexec/"fastsecrets").install Dir["libexec/fastsecrets/*"]
  end

  def caveats
    <<~EOS
      Start with: fastsecrets init
      On a Mac, for a key kept in the Secure Enclave: brew install age-plugin-se
      (before the first init).
    EOS
  end

  test do
    assert_equal "fastsecrets #{version}", shell_output("#{bin}/fastsecrets version").strip
    assert_match "fastsecrets init", shell_output("#{bin}/fastsecrets help")
  end
end
