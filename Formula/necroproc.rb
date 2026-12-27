class Necroproc < Formula
  desc "Necromantic process manager — raise, pin, and banish processes from one grimoire"
  homepage "https://github.com/NoManColonies/necroproc"
  license "MIT"

  raise "necroproc requires macOS (Apple Silicon or Intel)" unless OS.mac?

  depends_on :macos # Both binaries run on macOS 11 or later, Homebrew's minimum.

  on_macos do
    on_arm do
      url "https://github.com/NoManColonies/necroproc/releases/download/0.7/necroproc-0.7-aarch64-apple-darwin.tar.gz"
      sha256 "0ee837558bb66def225eaff4d792b6b5f56da43b69df48ab14d9781dcff0c2ca"
    end
    on_intel do
      url "https://github.com/NoManColonies/necroproc/releases/download/0.7/necroproc-0.7-x86_64-apple-darwin.tar.gz"
      sha256 "fad96bdc8651d343f4ff63bbeca9932094a6cb4c239045f28d0ee2c5af650abb"
    end
  end

  def install
    bin.install "necroproc"
    prefix.install "LICENSE"
  end

  test do
    assert_equal "necroproc 0.7.0", shell_output("#{bin}/necroproc --version").strip
  end
end
