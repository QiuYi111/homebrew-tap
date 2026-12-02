class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.0/ontrop-0.6.0-macos-arm64.tar.gz"
      sha256 "80592a12b5a2a3baa50f5e30d20d8cd8740ac8d18115c68240ed38b75a1ca33d"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.0/ontrop-0.6.0-macos-x86_64.tar.gz"
      sha256 "5fd1cc810e91177b97b3c1ebbb6d6d9ded0e0a51994f586057334afe9327fb06"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
