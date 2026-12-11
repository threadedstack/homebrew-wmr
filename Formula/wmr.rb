class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.97/wmr-0.0.97-macos-arm64"
  version "0.0.97"
  sha256 "3cfab7d69976b44fe4e6cfc4917d7bf1931ea227d47db9e8031de0bd3ece345d"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.97-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
