class Dripgrep < Formula
  desc "ripgrep-class search for structured data (Parquet, Arrow, DuckDB, SQLite, Excel, CSV/JSONL)"
  homepage "https://github.com/jonasfoe/dripgrep"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-arm64.tar.gz"
      sha256 "1f226e28a260235ed73d0cf2e37590365bfc06c0e2e83cc29a2e1c4c11480021"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-x64.tar.gz"
      sha256 "24d1286bba074c0424c8c9d34788e9f2ae6e6826dbf45e8fe8f7fcd642d0fc8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-arm64.tar.gz"
      sha256 "0667e8e5afd19299b66eeabfa04204555ea6180e405a740d45ba1e94b9dc00ab"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-x64.tar.gz"
      sha256 "c57f69cbabca0e7d1c958eafaa15ceb7c742f731d69700d552b7ba9edc15c372"
    end
  end

  def install
    bin.install "dripgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dripgrep --version")
  end
end
