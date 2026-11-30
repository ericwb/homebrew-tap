class Mempig < Formula
  desc "Show memory usage and the processes hogging it"
  homepage "https://github.com/ericwb/mempig"
  url "https://github.com/ericwb/mempig/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c0a95a9cad022e6c23ce60217c7b013abe7aec196f5b8aaac0d7da3e565c220d"
  license "GPL-3.0-only"
  head "https://github.com/ericwb/mempig.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mempig --version")
    assert_match "Memory", shell_output(bin/"mempig")
  end
end
