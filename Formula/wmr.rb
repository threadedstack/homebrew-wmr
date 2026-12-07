class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.84/wmr-0.0.84-macos-arm64"
  version "0.0.84"
  sha256 "e9aef66da63dd243853ac83dd1bf26cf54bc7e6f03c8c76bbc84b7402dc37189"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.84-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
