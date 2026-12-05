class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.4"

  # Only macOS binaries are published. The top-level url/sha256 give every
  # platform something to parse; on_macos overrides them with arch-specific
  # builds. Without a top-level url Homebrew rejects the formula outright
  # ("formula requires at least a URL") on platforms the on_macos block skips.
  url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.4/ontrop-0.7.4-macos-universal.tar.gz"
  sha256 "f4bec177e3380e577c529f962352c69528edd1907ff454e0dadf5c8df4c32e19"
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
