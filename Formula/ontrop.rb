class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.4.1/ontrop-0.4.1-macos-arm64.tar.gz"
      sha256 "95969ad1b79784e5139a6442db91559dd4364f31438b8cecd07f66af3063dd8a"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.4.1/ontrop-0.4.1-macos-x86_64.tar.gz"
      sha256 "6649cb9c7c4c2731c60fa5f93535b3a0fa1e227f832851b72a1b6e6ac111fe52"
    end
  end

  def install
    bin.install "ontrop"
    (share/"ontrop").install "src"
    (share/"ontrop").install "examples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
