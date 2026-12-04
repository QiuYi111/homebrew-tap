class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.3"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.3/ontrop-0.7.3-macos-arm64.tar.gz"
      sha256 "0942b62d0ac36c0d5da3eb7f399b41378880fbdc7d6457a8366d45d2f571f2e5"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.3/ontrop-0.7.3-macos-x86_64.tar.gz"
      sha256 "106c72142aaacf9c1ae41dd3609a1308ea1393f212387805dc6b4fd32c8a30fc"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
