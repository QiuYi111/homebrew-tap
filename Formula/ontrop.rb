class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.4"

  # Only macOS binaries are published; state that explicitly instead of leaving
  # a platform with no `url`, which Homebrew rejects as an invalid formula.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.4/ontrop-0.7.4-macos-arm64.tar.gz"
      sha256 "04c45fc82430f0843899ffd7ea4f8ce54276ae090757bbe31512cde729f311e0"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.4/ontrop-0.7.4-macos-x86_64.tar.gz"
      sha256 "78cacc73690a1226c1dbce4a3708794ee2e0a1ad664aa542b6037cdde123a06b"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
