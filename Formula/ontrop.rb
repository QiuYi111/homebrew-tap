class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.5"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.5/ontrop-0.6.5-macos-arm64.tar.gz"
      sha256 "69d14d9a7815faf6477b19b0436010ff15411e6a4273f91c45497682d57a5ddb"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.5/ontrop-0.6.5-macos-x86_64.tar.gz"
      sha256 "f6853c2f95ec42feb09f4b2411a1ec67c6dff773df36bca98a6ad81e78b557e0"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
