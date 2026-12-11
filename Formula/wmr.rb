class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.93/wmr-0.0.93-macos-arm64"
  version "0.0.93"
  sha256 "906b14886be2d365ae14bb5174617034879392eddccc4d7a22586a3b4d3803ca"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.93-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
