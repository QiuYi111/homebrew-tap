class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.5"

  # Only macOS binaries are published. The top-level url/sha256 give every
  # platform something to parse; on_macos overrides them with arch-specific
  # builds. Without a top-level url Homebrew rejects the formula outright
  # ("formula requires at least a URL") on platforms the on_macos block skips.
  url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.5/ontrop-0.7.5-macos-universal.tar.gz"
  sha256 "b947c5bf4e650b213f8788306f48fbdae2b66890477dc5f1c2ed6609894dc978"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.5/ontrop-0.7.5-macos-arm64.tar.gz"
      sha256 "6a5e59ae3e4093e5a04dc04032d5b6d09a6802d886a72838164fab1fcd30c548"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.5/ontrop-0.7.5-macos-x86_64.tar.gz"
      sha256 "a452c4125211c1aad07d4b726006e93f104639b0a49ebda003cc1dc9caf811db"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
