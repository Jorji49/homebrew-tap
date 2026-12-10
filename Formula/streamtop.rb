# frozen_string_literal: true

class Streamtop < Formula
  desc "HLS/DASH/IPTV stream diagnostics in the terminal"
  homepage "https://github.com/Jorji49/streamtop"
  url "https://github.com/Jorji49/streamtop/archive/refs/tags/v1.10.0.tar.gz"
  sha256 "f8e13d7639d315f670d2b33ef2614cd12ca57bb3b1a9db399b8ca4d30de0f6ce"
  license "MIT"
  head "https://github.com/Jorji49/streamtop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"streamtop", "completions")
    (man1/"streamtop.1").write Utils.safe_popen_read(bin/"streamtop", "man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamtop --version")
    assert_match "streamtop", shell_output("#{bin}/streamtop --help")
  end
end
