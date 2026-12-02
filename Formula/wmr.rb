class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.72/wmr-0.0.72-macos-arm64"
  version "0.0.72"
  sha256 "5eb2de956a06dfbc0189609db30f921f360dfdb775ac93652c3987b7664c1352"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.72-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
