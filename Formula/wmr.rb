class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.96/wmr-0.0.96-macos-arm64"
  version "0.0.96"
  sha256 "91ef7bcaa0a6ca43a100d161b919a7b57488c30118963d453d5eb0ee33340201"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.96-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
