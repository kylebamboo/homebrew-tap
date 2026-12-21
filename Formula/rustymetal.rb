class Rustymetal < Formula
  desc "Zero-dependency Apple Silicon Metal LLM engine in pure Rust"
  homepage "https://rustymetal.org"
  url "https://github.com/kylebamboo/rustymetal/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "daea8a008852401287284b2f151660c56e7c3907ff86fee81264a86b4c02990e"
  license "MIT"
  head "https://github.com/kylebamboo/rustymetal.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos
  depends_on arch: :arm64

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/rustymetal")
  end

  test do
    assert_match "rustymetal", shell_output("#{bin}/rustymetal --help")
  end
end
