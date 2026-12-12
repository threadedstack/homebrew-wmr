class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.99/wmr-0.0.99-macos-arm64"
  version "0.0.99"
  sha256 "39d3928dae625502d62bf7f888478dd17546b92614a7ea60b851c77cde08eac5"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.99-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
