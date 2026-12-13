class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.104/wmr-0.0.104-macos-arm64"
  version "0.0.104"
  sha256 "3533624af79e87e9ff0065652be1f6490f30e4162fc9d01e81fe69554eb5cf3c"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.104-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
