class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.68/wmr-0.0.68-macos-arm64"
  version "0.0.68"
  sha256 "0ae27027a14a5c4a613a90a1c4cde3ab4efd7bf661c5e1fd01a5a3955add4a82"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.68-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
