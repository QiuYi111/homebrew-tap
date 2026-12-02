class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.2"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.2/ontrop-0.6.2-macos-arm64.tar.gz"
      sha256 "34d4ddeaf07cbc80fdb8ffbdd478c7054d38beb2b2e3377c9c165169d618a5b8"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.2/ontrop-0.6.2-macos-x86_64.tar.gz"
      sha256 "feae5a07c9863303697419676a8f30233d7728c8e0ea4d31bf8cc5650acdb3d9"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
