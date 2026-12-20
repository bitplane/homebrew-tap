class Rars < Formula
  desc "Create, extract, test and repair RAR archives"
  homepage "https://bitplane.net/dev/rust/rars"
  url "https://github.com/bitplane/rars/archive/refs/tags/v0.13.5.tar.gz"
  sha256 "7871d68f4f769065a66683627a2471f08ee5f48e05553824563b77a0fdb36c00"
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
