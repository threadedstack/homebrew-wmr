class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.86/wmr-0.0.86-macos-arm64"
  version "0.0.86"
  sha256 "c7d418d81349fc1784d795591993e9928d22b6e830837d0d153777d21999fb51"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.86-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
