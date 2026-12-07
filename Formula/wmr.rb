class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.83/wmr-0.0.83-macos-arm64"
  version "0.0.83"
  sha256 "b286d8db14948ce9c2a6f6a1db8e9749e056a42869d16fc3189b814cc05a06ac"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.83-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
