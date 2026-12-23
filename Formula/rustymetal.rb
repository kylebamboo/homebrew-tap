class Rustymetal < Formula
  desc "Zero-dependency Apple Silicon Metal LLM engine in pure Rust"
  homepage "https://rustymetal.org"
  url "https://github.com/kylebamboo/rustymetal/releases/download/v0.5.0/rustymetal-0.5.0-darwin-arm64.tar.gz"
  sha256 "b44e0277714a749e3c226fdb512a727e6e88f53768e0ca96c46a6a677555d37c"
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
