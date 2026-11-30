class Mempig < Formula
  desc "Show memory usage and the processes hogging it"
  homepage "https://github.com/ericwb/mempig"
  url "https://github.com/ericwb/mempig/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "4a8cc113388d1d25e8a7c3a18f6b4962b0a4bb7d185039e5f3b211a7832911b8"
  license "GPL-3.0-only"
  head "https://github.com/ericwb/mempig.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "mempig", shell_output("#{bin}/mempig --version")
    assert_match "Memory", shell_output(bin/"mempig")
  end
end
