class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.94/wmr-0.0.94-macos-arm64"
  version "0.0.94"
  sha256 "71da932c45b62212fe82653e7251f102f68f5ce4a143be13c07c8ba6273aab05"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.94-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
