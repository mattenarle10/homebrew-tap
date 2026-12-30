class Woodbin < Formula
  desc "Review Git worktrees and clean up local branches"
  homepage "https://github.com/mattenarle10/woodbin"
  url "https://github.com/mattenarle10/woodbin/archive/refs/tags/v0.2.3.tar.gz"
  sha256 "6f2c82d96535b15b13aad759693772dd8be85d893e3190586c05a023be402683"
  license "MIT"
  head "https://github.com/mattenarle10/woodbin.git", branch: "main"

  depends_on "rust" => :build
  depends_on "git"
  uses_from_macos "lsof"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "woodbin #{version}", shell_output("#{bin}/wb --version")
    assert_equal shell_output("#{bin}/wb --version"), shell_output("#{bin}/woodbin --version")
    system bin/"wb", "skills", "install", "--project"
    assert_path_exists testpath/".agents/skills/woodbin/SKILL.md"
    assert_path_exists testpath/".claude/skills/woodbin/SKILL.md"
  end
end
