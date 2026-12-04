# Template for abe238/homebrew-tap. `just release` fills in 0.1.3 and
# cca33ecc3027567501eb37b08e53bc11e4736a5df3df4980df5c8bd2e8480868 and writes dist/marathon.rb; copy that to Formula/marathon.rb in
# the tap. Install with: brew install abe238/tap/marathon
class Marathon < Formula
  desc "Keeps your Mac awake while AI agents and local models work"
  homepage "https://marathon.abediaz.ai"
  url "https://github.com/abe238/marathon/releases/download/v0.1.3/Marathon-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "cca33ecc3027567501eb37b08e53bc11e4736a5df3df4980df5c8bd2e8480868"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    # The archive holds only Marathon.app, so Homebrew unpacks into it: install its Contents.
    (prefix/"Marathon.app").install "Contents"
    bin.install_symlink prefix/"Marathon.app/Contents/Helpers/marathon"
  end

  def caveats
    <<~EOS
      The `marathon` command is ready. For the menu bar app, link it into Applications:
        ln -sfn #{opt_prefix}/Marathon.app ~/Applications/Marathon.app
        open ~/Applications/Marathon.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/marathon --version")
  end
end
