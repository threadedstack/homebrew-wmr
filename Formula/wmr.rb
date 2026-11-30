class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.67/wmr-0.0.67-macos-arm64"
  version "0.0.67"
  sha256 "a266185ec7cb86d7f2fac28e6cbf6442b797bdaeae8855d13420bb6421a1fda3"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.67-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
