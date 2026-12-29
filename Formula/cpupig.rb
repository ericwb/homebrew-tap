class Cpupig < Formula
  desc "Show CPU usage and the processes hogging it"
  homepage "https://github.com/ericwb/cpupig"
  url "https://github.com/ericwb/cpupig/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d7ad003dfedf1e0d821c5bd218016ffcec2776981609b37ace867efcc153d03c"
  license "GPL-3.0-only"
  head "https://github.com/ericwb/cpupig.git", branch: "main"

  depends_on "rust" => :build

  def install
    # cpupig's version comes from the release tag; Cargo.toml only holds a
    # placeholder. Stamp it the same way the release workflow does.
    if build.stable?
      inreplace "Cargo.toml", /^version = ".*"$/, "version = \"#{version}\""
      inreplace "Cargo.lock", /(name = "cpupig"\nversion = )"[^"]*"/, "\\1\"#{version}\""
    end
    system "cargo", "install", *std_cargo_args
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cpupig --version")
    assert_match "CPU", shell_output(bin/"cpupig")
    assert_path_exists man1/"cpupig.1"
  end
end
