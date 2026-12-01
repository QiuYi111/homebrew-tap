class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.6"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.6/ontrop-0.3.6-macos-arm64.tar.gz"
      sha256 "c052cd4605a42e2b21b542087d8fa1e149c6c073730c2a329515001dda48395b"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.6/ontrop-0.3.6-macos-x86_64.tar.gz"
      sha256 "d43d7c1634bfc97ed599d22724c69eb0b856fc1a83b96892ae0a3b0248f3e798"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
