class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.101/wmr-0.0.101-macos-arm64"
  version "0.0.101"
  sha256 "cdd8b1c3c5a65d5a84724182298846cf1880731d4a6785e04ecab11771202c90"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.101-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
