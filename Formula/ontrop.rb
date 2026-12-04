class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.0/ontrop-0.7.0-macos-arm64.tar.gz"
      sha256 "44a6c74b7ed8da4c250436febeb4aee540b41dfdd192dfeab2862a20390e61d2"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.0/ontrop-0.7.0-macos-x86_64.tar.gz"
      sha256 "d992187d1c7543d42bc656cd156011d741dab36509f44ce71d2cd8b96979f604"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
