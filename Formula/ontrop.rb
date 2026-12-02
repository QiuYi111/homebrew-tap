class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.8"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.8/ontrop-0.6.8-macos-arm64.tar.gz"
      sha256 "85149a1e851921ab42dc9118b79210ce8a907e180efbf14575bf8fd115013718"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.8/ontrop-0.6.8-macos-x86_64.tar.gz"
      sha256 "8f9734254c76de9457674fef7e91276a2ee03abdddeae0c31acc676defaa3e0c"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
