class Rustymetal < Formula
  desc "Zero-dependency Apple Silicon Metal LLM engine in pure Rust"
  homepage "https://rustymetal.org"
  url "https://github.com/kylebamboo/rustymetal/releases/download/v0.5.3/rustymetal-0.5.3-darwin-arm64.tar.gz"
  sha256 "84d80d3518fd5b7643f10d6b3f434b1ce9c517a4ac3a481a91d30289528d03be"
  license "MIT"

  head do
    url "https://github.com/kylebamboo/rustymetal.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on :macos
  depends_on arch: :arm64

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/rustymetal")
    else
      bin.install "bin/rustymetal"
      lib.install "lib/librustymetal_capi.0.dylib", "lib/librustymetal_capi.dylib"
      (lib/"pkgconfig").install "lib/pkgconfig/rustymetal.pc"
      include.install "include/rustymetal.h"
    end
  end

  test do
    assert_match "rustymetal", shell_output("#{bin}/rustymetal --version")
  end
end
