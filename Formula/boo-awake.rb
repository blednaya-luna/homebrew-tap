class BooAwake < Formula
  desc "Keep your Mac awake while an ASCII ghost floats in the terminal"
  homepage "https://github.com/blednaya-luna/boo-awake"
  url "https://github.com/blednaya-luna/boo-awake/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "27cfbd54e9ba40f99b37b8f58815bc7e27100c80caeb0aa58b6920eaf7d6bbbf"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  def install
    system "swiftc", "-O", "-swift-version", "5", "boo.swift", "-o", "boo"
    bin.install "boo"
  end

  test do
    assert_equal "boo #{version}", shell_output("#{bin}/boo --version").strip
    # Without a terminal boo refuses to start, before it touches caffeinate.
    assert_match "interactive terminal", shell_output("#{bin}/boo 2>&1 </dev/null", 1)
  end
end
