class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.90/wmr-0.0.90-macos-arm64"
  version "0.0.90"
  sha256 "ff330ed3ddede73775cb6de7666c76e13d716c3863903fe545ff5f34697df807"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.90-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
