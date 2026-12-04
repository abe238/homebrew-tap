# Homebrew formula for the tap repository abe238/homebrew-tap (Formula/fastsecrets.rb).
# This file is a template: the release workflow (scripts/render-formula.sh) fills in the
# version and the four sha256 placeholders from the release's SHA256SUMS and publishes
# the result. Install: brew install abe238/tap/fastsecrets
class Fastsecrets < Formula
  desc "Encrypted secrets for people and AI agents, with a millisecond read path"
  homepage "https://github.com/abe238/fastsecrets"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-apple-darwin.tar.gz"
      sha256 "088e4a9038c54d50644ecf4e4f6b98cc72a47f2d0d4c21adbee460aee49b9d89"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-apple-darwin.tar.gz"
      sha256 "0f0c9e749665efbeafab09f6f5a4afa8e9740440bedd069198306b569e10dea9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3eee1884f0218ec7224b0ccde168c6fde1819321337c04483ae30bbd44f1f90"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-unknown-linux-musl.tar.gz"
      sha256 "167a321871b7f51a186fd4b6472a5a1200933716c3597dd952f0ee0c678179e8"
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
