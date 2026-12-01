class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.69/wmr-0.0.69-macos-arm64"
  version "0.0.69"
  sha256 "44aba9e021e41393a0bd82bb490ec40f021c0edd1a4733f0664926efc7eb21e5"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.69-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
