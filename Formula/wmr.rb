class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.82/wmr-0.0.82-macos-arm64"
  version "0.0.82"
  sha256 "74b05618479350f369a8e2de77f0960ad04977de086ada3b26df1873b3ddce4f"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.82-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
