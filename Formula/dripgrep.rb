class Dripgrep < Formula
  desc "ripgrep-class search for structured data (Parquet, Arrow, DuckDB, SQLite, Excel, CSV/JSONL)"
  homepage "https://github.com/jonasfoe/dripgrep"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-arm64.tar.gz"
      sha256 "ccf3a66e3910237a6f6355146ae0722c043dcb682816e721b2ebaec96cbbd9ae"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-x64.tar.gz"
      sha256 "36129093aa1d59029d1a5aaabe33e1a4cacdca57af7db1690673d6b564f1fd01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-arm64.tar.gz"
      sha256 "e9850ac218d37ec55f340b67ab0f13afa1ccf8df24a5cb3027e90e2489144dae"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-x64.tar.gz"
      sha256 "36726f85abad47971c5f92902afb43486706a455359a16c734b7fa6d8f1b1409"
    end
  end

  def install
    bin.install "dripgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dripgrep --version")
  end
end
