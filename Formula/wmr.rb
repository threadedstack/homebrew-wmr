class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.112/wmr-0.0.112-macos-arm64"
  version "0.0.112"
  sha256 "59187a84a3447f91f47290abb9a72e6fa7e6eace8c70559ba4e84b93eb55aa73"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.112-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
