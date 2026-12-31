class LdapServer < Formula
  desc "Directory server with certificate and SSH-key auth and change notifications"
  homepage "https://github.com/ericwb/ldap-server"
  url "https://github.com/ericwb/ldap-server/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5b718a3ea3960e868cd4d3fb34b460c6fefdb3ad77b02889bae2f576fe9ba2ba"
  license "GPL-3.0-only"
  head "https://github.com/ericwb/ldap-server.git", branch: "main"

  depends_on "rust" => :build

  def install
    # ldap-server's version comes from the release tag; Cargo.toml only holds
    # a placeholder. Stamp it the same way the release workflow does.
    if build.stable?
      inreplace "Cargo.toml", /^version = ".*"$/, "version = \"#{version}\""
      inreplace "Cargo.lock", /(name = "ldap-server"\nversion = )"[^"]*"/, "\\1\"#{version}\""
    end
    system "cargo", "install", *std_cargo_args
    man1.install Dir["man/*.1"]
    pkgshare.install "ldap-server.example.toml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldap-server --version")
    assert_match "{ARGON2}", pipe_output("#{bin}/ldap-server hash-password", "secret\n")
    (testpath/"ldap-server.toml").write <<~TOML
      suffixes = ["dc=example,dc=com"]
      data_dir = "data"
    TOML
    assert_match "created cn=admin,dc=example,dc=com", pipe_output("#{bin}/ldap-server init", "secret\n")
    assert_path_exists man1/"ldap-server.1"
  end
end
