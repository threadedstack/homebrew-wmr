class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.70/wmr-0.0.70-macos-arm64"
  version "0.0.70"
  sha256 "5ef04a76507fc69e9969faf0dd363b0cee9137ad1c442e5ba4f576dc1d3e8a3f"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.70-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
