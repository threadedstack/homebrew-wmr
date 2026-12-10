class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.92/wmr-0.0.92-macos-arm64"
  version "0.0.92"
  sha256 "a51ebbf5c3057dd55be3d56b506a43d6c6442ae65d65a2815946cfa0f63b6ac8"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.92-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
