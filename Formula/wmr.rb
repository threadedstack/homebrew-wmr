class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.95/wmr-0.0.95-macos-arm64"
  version "0.0.95"
  sha256 "3b26db90f0d04d0599a45ca3d62988ee76a44b85121a2eaa3b7ed152200ec35f"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.95-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
