# Homebrew formula for the tap repository abe238/homebrew-tap (Formula/fastsecrets.rb).
# This file is a template: the release workflow (scripts/render-formula.sh) fills in the
# version and the four sha256 placeholders from the release's SHA256SUMS and publishes
# the result. Install: brew install abe238/tap/fastsecrets
class Fastsecrets < Formula
  desc "Encrypted secrets for people and AI agents, with a millisecond read path"
  homepage "https://github.com/abe238/fastsecrets"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-apple-darwin.tar.gz"
      sha256 "ddc32314fdf468dd89cc6d3675c659edeaf6dc80ccfcd32e9bc964281505942a"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-apple-darwin.tar.gz"
      sha256 "b80ed34315b146bcbc7d1edc011685232a6ced9ba53cacf5affdce3a2eb4ee3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23afffef742c8bc764076a1496a9251a8f07bd89ca4eff63b20959a5c544c90f"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89fc18012662197a98f10284983c9439da1e6ca56ba6d04402e63c585fab9e54"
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
