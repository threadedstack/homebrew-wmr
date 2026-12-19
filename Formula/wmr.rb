class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.110/wmr-0.0.110-macos-arm64"
  version "0.0.110"
  sha256 "9bd38c88c98c54e4d3a7759890ee61809f2dd8b869aac7985357a9e2fa861dd2"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.110-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
