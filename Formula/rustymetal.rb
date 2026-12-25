class Rustymetal < Formula
  desc "Zero-dependency Apple Silicon Metal LLM engine in pure Rust"
  homepage "https://rustymetal.org"
  url "https://github.com/kylebamboo/rustymetal/releases/download/v0.5.1/rustymetal-0.5.1-darwin-arm64.tar.gz"
  sha256 "66dff9d5200719f846a74d27a016cd2df6b284b8aa5d24c83899220996de52a4"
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
