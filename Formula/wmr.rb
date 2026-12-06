class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.80/wmr-0.0.80-macos-arm64"
  version "0.0.80"
  sha256 "a164995bc28dd2c46f9a462e6660db57e2730ea3fd4f28c1eb4f774a36ce9c73"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.80-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
