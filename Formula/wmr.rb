class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.89/wmr-0.0.89-macos-arm64"
  version "0.0.89"
  sha256 "5a7fa9e54d92bd0f922b243a56348066fd3b6540f820c2944853ec934302bc0b"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.89-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
