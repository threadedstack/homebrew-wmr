class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.100/wmr-0.0.100-macos-arm64"
  version "0.0.100"
  sha256 "9b1c746baa39f746c5dd60682b79073fd0d455304d8618f47ce63f9ae72abe10"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.100-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
