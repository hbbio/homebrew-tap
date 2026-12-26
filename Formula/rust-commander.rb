class RustCommander < Formula
  desc "Dual-pane terminal file manager inspired by Midnight Commander"
  homepage "https://github.com/hbbio/rc"
  url "https://github.com/hbbio/rc/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "71cac9ebbcf43dc7314d4696ceab253b8aadcf82c2da8829d57905a8aa192ca6"
  license "GPL-3.0-or-later"

  depends_on "rust" => :build

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/app"), "--bin", "rc"
    mv bin/"rc", bin/"rust-commander"
  end

  test do
    ENV["XDG_CONFIG_HOME"] = testpath.to_s
    (testpath/"mc").mkpath
    (testpath/"mc/ini").write "[Midnight-Commander]\nskin=dark\n"
    system bin/"rust-commander", "--import-mc-skin"
    assert_match "skin=dark", (testpath/"rc/settings.ini").read
    assert_match version.to_s, shell_output("#{bin}/rust-commander --version")
    refute_path_exists bin/"rc"
  end
end
