class Mempig < Formula
  desc "Show memory usage and the processes hogging it"
  homepage "https://github.com/ericwb/mempig"
  url "https://github.com/ericwb/mempig/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2f2aac846b5ca62dc944327e717c65876801ec8661f39ad1624824fc09995a27"
  license "GPL-3.0-only"
  head "https://github.com/ericwb/mempig.git", branch: "main"

  depends_on "rust" => :build

  def install
    # mempig's version comes from the release tag; Cargo.toml only holds a
    # placeholder. Stamp it the same way the release workflow does.
    if build.stable?
      inreplace "Cargo.toml", /^version = ".*"$/, "version = \"#{version}\""
      inreplace "Cargo.lock", /(name = "mempig"\nversion = )"[^"]*"/, "\\1\"#{version}\""
    end
    system "cargo", "install", *std_cargo_args
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mempig --version")
    assert_match "Memory", shell_output(bin/"mempig")
    assert_path_exists man1/"mempig.1"
  end
end
