class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.113/wmr-0.0.113-macos-arm64"
  version "0.0.113"
  sha256 "963a4efe1665f9050cfd49114ddbbb39bd1a41f614b2fd94bec28a8de5b39931"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.113-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
