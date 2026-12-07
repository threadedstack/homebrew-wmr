class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.85/wmr-0.0.85-macos-arm64"
  version "0.0.85"
  sha256 "b7f4ee414933e9090b199abfa02f0b760a906e84f438a9495577cf2e9322116c"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.85-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
