class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.66/wmr-0.0.66-macos-arm64"
  version "0.0.66"
  sha256 "344e45f678b2ba598d42dd36b1ef3ae610eb2866611aa601bd3617a75c43cb35"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.66-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
