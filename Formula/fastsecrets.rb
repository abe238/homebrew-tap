# Homebrew formula for the tap repository abe238/homebrew-tap (Formula/fastsecrets.rb).
# This file is a template: the release workflow (scripts/render-formula.sh) fills in the
# version and the four sha256 placeholders from the release's SHA256SUMS and publishes
# the result. Install: brew install abe238/tap/fastsecrets
class Fastsecrets < Formula
  desc "Post-quantum encrypted secrets for people and AI agents"
  homepage "https://github.com/abe238/fastsecrets"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-apple-darwin.tar.gz"
      sha256 "c98a80c5b559e795fb07f074df3c32fa3a4ac75062fe486cf575b92bb1ae24a9"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-apple-darwin.tar.gz"
      sha256 "32721155c378d9c129d85b07933275908dbf1b7134993192fe9475575641e317"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2b8a0a6a47c11a361073a36593703a161c00326ed6171109edc612743be92b9"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-unknown-linux-musl.tar.gz"
      sha256 "563cff7cfdec3c4bebb9ae6119c182cf44bc3c3bb1a3848e34c7cdeb01d5052a"
    end
  end

  def install
    # The binary finds its helper scripts at <its own folder>/../libexec/fastsecrets/<version>;
    # the tarball holds one folder named for the version.
    bin.install "bin/fastsecrets"
    (libexec/"fastsecrets").install Dir["libexec/fastsecrets/*"]
    # The hourly job of 0.6.0 runs <opt>/libexec/fastsecrets/fastsecrets-sync, a path this
    # layout no longer has: a stand-in there hands the hour to `fastsecrets sync run` until
    # `fastsecrets sync install` replaces the job.
    cp libexec/"fastsecrets/#{version}/_fastsecrets-old-job", libexec/"fastsecrets/fastsecrets-sync"
    chmod 0755, libexec/"fastsecrets/fastsecrets-sync"
  end

  def caveats
    <<~EOS
      Start with: fastsecrets init
    EOS
  end

  test do
    assert_equal "fastsecrets #{version}", shell_output("#{bin}/fastsecrets version").strip
    assert_match "fastsecrets init", shell_output("#{bin}/fastsecrets help")
  end
end
