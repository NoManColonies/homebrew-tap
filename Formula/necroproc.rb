class Necroproc < Formula
  desc "Necromantic process manager — raise, pin, and banish processes from one grimoire"
  homepage "https://github.com/NoManColonies/necroproc"
  license "MIT"

  raise "necroproc requires macOS (Apple Silicon or Intel)" unless OS.mac?

  depends_on :macos # Both binaries run on macOS 11 or later, Homebrew's minimum.

  on_macos do
    on_arm do
      url "https://github.com/NoManColonies/necroproc/releases/download/0.6/necroproc-0.6-aarch64-apple-darwin.tar.gz"
      sha256 "01106c3430d427a57976893c8ab36ee4179a5b8d7d9af5e927b0373a2aa55734"
    end
    on_intel do
      url "https://github.com/NoManColonies/necroproc/releases/download/0.6/necroproc-0.6-x86_64-apple-darwin.tar.gz"
      sha256 "cfdfbf5fee17e5a24e39f7113807f6f67d4b3394f8fb5622d4ed14b8e1710cce"
    end
  end

  def install
    bin.install "necroproc"
    prefix.install "LICENSE"
  end

  test do
    assert_equal "necroproc 0.6.0", shell_output("#{bin}/necroproc --version").strip
  end
end
