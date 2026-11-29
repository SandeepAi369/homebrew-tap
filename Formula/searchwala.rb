class Searchwala < Formula
  desc "Meta-search engine and zero-dependency MCP server in Rust"
  homepage "https://github.com/SandeepAi369/SearchWala"
  url "https://github.com/SandeepAi369/SearchWala/archive/refs/tags/v8.3.1.tar.gz"
  sha256 "7fe9aa051a8c7c219a7c91d1e597d1880a82d39908f82bfb74e2bc3ec20ca701"
  license "Apache-2.0"
  head "https://github.com/SandeepAi369/SearchWala.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  on_linux do
    depends_on "llvm" => :build
    depends_on "perl" => :build
  end

  def install
    ENV["LIBCLANG_PATH"] = Formula["llvm"].opt_lib.to_s if OS.linux?
    system "cargo", "install", *std_cargo_args, "--bin", "searchwala"
  end

  test do
    assert_match "searchwala #{version}", shell_output("#{bin}/searchwala --version")
  end
end
