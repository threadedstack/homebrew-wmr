class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.109/wmr-0.0.109-macos-arm64"
  version "0.0.109"
  sha256 "8f2c2f5d33a047d7d8dc94013e900db47e9a0368e5c90adfb02c1d354ca2db30"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.109-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
