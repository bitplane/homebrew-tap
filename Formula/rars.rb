class Rars < Formula
  desc "Create, extract, test and repair RAR archives"
  homepage "https://bitplane.net/dev/rust/rars"
  url "https://github.com/bitplane/rars/archive/refs/tags/v0.13.6.tar.gz"
  sha256 "5e5b8a88862c47b0b396c37267281f3c073a99d6bc6b5181dc1e02e3a00fedc4"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/rars-cli")
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/rars.bash" => "rars"
    zsh_completion.install "completions/_rars"
    fish_completion.install "completions/rars.fish"
  end

  test do
    (testpath/"sample.txt").write "Hello, Homebrew!\n"
    system bin/"rars", "a", "sample.rar", "sample.txt"
    system bin/"unrars", "t", "sample.rar"
    system bin/"rars", "x", "sample.rar", "out/"
    assert_equal (testpath/"sample.txt").read, (testpath/"out/sample.txt").read
  end
end
