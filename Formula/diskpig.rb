class Diskpig < Formula
  desc "Show disk usage and the files hogging it"
  homepage "https://github.com/ericwb/diskpig"
  url "https://github.com/ericwb/diskpig/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f6b563ca2fd7d129a85f500b27be6942cec1023e4c61a26090fc79f95ff3ecb6"
  license "GPL-3.0-only"
  head "https://github.com/ericwb/diskpig.git", branch: "main"

  depends_on "rust" => :build

  def install
    # diskpig's version comes from the release tag; Cargo.toml only holds a
    # placeholder. Stamp it the same way the release workflow does.
    if build.stable?
      inreplace "Cargo.toml", /^version = ".*"$/, "version = \"#{version}\""
      inreplace "Cargo.lock", /(name = "diskpig"\nversion = )"[^"]*"/, "\\1\"#{version}\""
    end
    system "cargo", "install", *std_cargo_args
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diskpig --version")
    (testpath/"pigs/big.bin").write("x" * 100_000)
    (testpath/"pigs/small.txt").write("x")
    output = shell_output("#{bin}/diskpig --apparent #{testpath}/pigs")
    assert_match "Disk", output
    assert_match "big.bin", output
    assert_path_exists man1/"diskpig.1"
  end
end
