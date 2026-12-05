class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.76/wmr-0.0.76-macos-arm64"
  version "0.0.76"
  sha256 "85437f6283bb73dc6c765c21393e1b2d09137da600fee2c30b96a93394910a2c"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.76-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
