class Dripgrep < Formula
  desc "ripgrep-class search for structured data (Parquet, Arrow, DuckDB, SQLite, Excel, CSV/JSONL)"
  homepage "https://github.com/jonasfoe/dripgrep"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-arm64.tar.gz"
      sha256 "0de53c41b8f75e6aba9bd6de2279149c637804f0e7a87d37a1bd9bbe206a4deb"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-darwin-x64.tar.gz"
      sha256 "63103a9769d66520bf0025488df3cc1a5d6576a2fdf14507a0e6a68fadf87972"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-arm64.tar.gz"
      sha256 "45dd7e3aae367a370b9b8cf999a7cbcb7f9d3f8fed147a61f0525286f9db99c2"
    else
      url "https://github.com/jonasfoe/dripgrep/releases/download/v#{version}/dripgrep-linux-x64.tar.gz"
      sha256 "75a35f3e74ac8f1f4da9b7f11737296e07a967cbf19ae9dff4805c82af736ed5"
    end
  end

  def install
    bin.install "dripgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dripgrep --version")
  end
end
