# Template for abe238/homebrew-tap. `just release` fills in 0.1.1 and
# 905e5ea27cb7ddbb7f78c8eb7f420f9619d4981b6909b365a4196d6b56099f8d and writes dist/marathon.rb; copy that to Formula/marathon.rb in
# the tap. Install with: brew install abe238/tap/marathon
class Marathon < Formula
  desc "Keeps your Mac awake while AI agents and local models work"
  homepage "https://marathon.abediaz.ai"
  url "https://github.com/abe238/marathon/releases/download/v0.1.1/Marathon-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "905e5ea27cb7ddbb7f78c8eb7f420f9619d4981b6909b365a4196d6b56099f8d"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    prefix.install "Marathon.app"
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
