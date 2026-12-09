class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.87/wmr-0.0.87-macos-arm64"
  version "0.0.87"
  sha256 "846d3dfc625bd2d59c669db2e05585e6375867b259d8a20cafa1f64e6934eb1c"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.87-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
