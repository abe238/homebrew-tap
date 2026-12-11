# Homebrew formula for the tap repository abe238/homebrew-tap (Formula/fastsecrets.rb).
# This file is a template: the release workflow (scripts/render-formula.sh) fills in the
# version and the four sha256 placeholders from the release's SHA256SUMS and publishes
# the result. Install: brew install abe238/tap/fastsecrets
class Fastsecrets < Formula
  desc "Post-quantum encrypted secrets for people and AI agents"
  homepage "https://github.com/abe238/fastsecrets"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-apple-darwin.tar.gz"
      sha256 "7d84e8acb9243f499a043ee32069ee0f1e3010cfa2e2347e836f102f7992f049"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-apple-darwin.tar.gz"
      sha256 "b909b632ac6afb5c52c363dae66c39a49c100f388519851d72094170cc518229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-aarch64-unknown-linux-musl.tar.gz"
      sha256 "031e225bff0dc341d98d368b678c66fb756231d6d012d1b75e9a8be78f88c2a9"
    end
    on_intel do
      url "https://github.com/abe238/fastsecrets/releases/download/v#{version}/fastsecrets-x86_64-unknown-linux-musl.tar.gz"
      sha256 "107872517d37953aca4c813e0f4163d7253350579985b27cfc309ee77f7c0259"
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
