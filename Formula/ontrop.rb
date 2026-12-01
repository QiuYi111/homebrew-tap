class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.4.2"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.4.2/ontrop-0.4.2-macos-arm64.tar.gz"
      sha256 "806cbb02de739d22d28b673659e1b728cc0f7f26a606bfaa42a048bed477f6e5"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.4.2/ontrop-0.4.2-macos-x86_64.tar.gz"
      sha256 "1dd6e3de703fbf3bc44a67c9ed521e38ee4138206bd29a179bac8b7637e2c8f0"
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
