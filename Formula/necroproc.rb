class Necroproc < Formula
  desc "Necromantic process manager — raise, pin, and banish processes from one grimoire"
  homepage "https://github.com/NoManColonies/necroproc"
  license "MIT"

  raise "necroproc requires macOS (Apple Silicon or Intel)" unless OS.mac?

  depends_on :macos # Both binaries run on macOS 11 or later, Homebrew's minimum.

  on_macos do
    on_arm do
      url "https://github.com/NoManColonies/necroproc/releases/download/0.7.1/necroproc-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "50df35d819f41284a2f4a572809a9ed886ccac9ccc961c579b6c05562b7e9658"
    end
    on_intel do
      url "https://github.com/NoManColonies/necroproc/releases/download/0.7.1/necroproc-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "c6f93f0fc46f760096fd681b1a89c81d3c5216983e6c5f0b94b9a2d6978b37f4"
    end
  end

  def install
    bin.install "necroproc"
    prefix.install "LICENSE"
  end

  test do
    assert_equal "necroproc 0.7.1", shell_output("#{bin}/necroproc --version").strip
  end
end
