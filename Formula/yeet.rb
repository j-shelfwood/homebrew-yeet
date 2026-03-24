class Yeet < Formula
  desc "Package your codebase for AI consumption in seconds"
  homepage "https://github.com/j-shelfwood/yeet"
  url "https://github.com/j-shelfwood/yeet/releases/download/v1.6.0/yeet-macos"
  version "1.6.0"
  sha256 "e4366c633d26c6d729b78a7f920b0339231f26698b89330eeeba61c1891eed63"
  license "MIT"

  depends_on :macos

  def install
    bin.install "yeet-macos" => "yeet"
  end

  test do
    assert_match "yeet", shell_output("#{bin}/yeet --version")
    assert_match "Package source code for LLM consumption", shell_output("#{bin}/yeet --help")
    system "#{bin}/yeet", "--list-only"
  end
end
