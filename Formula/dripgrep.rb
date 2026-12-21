class Dripgrep < Formula
  desc "ripgrep-class search for structured data (Parquet, Arrow, DuckDB, SQLite, Excel, CSV/JSONL)"
  homepage "https://github.com/jonasfoe/dripgrep"
  version "0.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-arm64.tar.gz"
      sha256 "3cb9d1117a67934a5f3f811a3a33321bd83bbdf4004d552ad4d1558806fbb9d6"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-x64.tar.gz"
      sha256 "940bb757bfa4038d39b9604aa8373e9868dd37d9ce4b2b15d3ea41e397e73934"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-arm64.tar.gz"
      sha256 "5e09f55ce1f60e0466dc91d95108ce5393269e8dfe5416807ad65ad991a68a59"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-x64.tar.gz"
      sha256 "1234d79d9019bda7bcb8ccbaed5841e44f07e7be691f8adc9cae89c3d3f1ee92"
    end
  end

  def install
    bin.install "dripgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dripgrep --version")
  end
end
