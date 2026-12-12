class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.98/wmr-0.0.98-macos-arm64"
  version "0.0.98"
  sha256 "d917527128e8b87be0f3a3def4a0fb55142b0c6bd63fbd4bf73f704579cd49e4"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.98-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
