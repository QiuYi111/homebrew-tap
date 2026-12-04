class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.1/ontrop-0.7.1-macos-arm64.tar.gz"
      sha256 "ecc226e1959dcd8cab6c65a98b4621bbf370f898333be34382dc0e1d79a3a758"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.1/ontrop-0.7.1-macos-x86_64.tar.gz"
      sha256 "08f296e101938e49c3eff4a50643420a922cd69277aad21ae448582493cd1da6"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
