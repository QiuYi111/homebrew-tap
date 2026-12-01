class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.9"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.9/ontrop-0.3.9-macos-arm64.tar.gz"
      sha256 "0870248c2823e6ed8b9755a4574e79001b87a103ebd592a12fbb2c24df7a1403"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.9/ontrop-0.3.9-macos-x86_64.tar.gz"
      sha256 "39a03289a87f46e3f9d9a8c1006c01eb650d7f39e46fc93b02b239ac72b7e158"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
