class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.6"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.6/ontrop-0.6.6-macos-arm64.tar.gz"
      sha256 "5ca871c124e870cee51576fce73ea960fcd169f485366f397ed5dd322a26146c"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.6/ontrop-0.6.6-macos-x86_64.tar.gz"
      sha256 "88e6772bf2f7a63f51803805d3f9d0fffe5df3fdb8e41a9c16415b835c04f49b"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
