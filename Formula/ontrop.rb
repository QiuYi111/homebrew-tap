class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.1"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.1/ontrop-0.6.1-macos-arm64.tar.gz"
      sha256 "50582528bc81bfb6e47f2893c4ac153dcdfc4db8993b00137dce88107dc186bb"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.1/ontrop-0.6.1-macos-x86_64.tar.gz"
      sha256 "a3ee0c747a96be8209ac8b815aadd1e17d70afd4bedb1a9696ded9dab206dda8"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
