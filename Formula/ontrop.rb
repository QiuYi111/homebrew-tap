class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.4"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.4/ontrop-0.3.4-macos-arm64.tar.gz"
      sha256 "0e315523e99262402fc5e2dd9912842b35b950441450923992f5479b1a2dcd50"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.4/ontrop-0.3.4-macos-x86_64.tar.gz"
      sha256 "c7a5adcd3445d8ffb544ee3e7c3f6fc9d0f9daea7ffc029b86e2818b87fdeb4d"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
