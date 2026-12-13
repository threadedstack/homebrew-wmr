class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.103/wmr-0.0.103-macos-arm64"
  version "0.0.103"
  sha256 "a769a1c9a358797a1e0f1bb57176ef0ebf91c27ac7b66da6007a66a3a34dce0f"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.103-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
