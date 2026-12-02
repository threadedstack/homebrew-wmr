class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.71/wmr-0.0.71-macos-arm64"
  version "0.0.71"
  sha256 "05dcf023cac18bea2d4a1b603858331a2a7f3c9443b0ed54814f08c5e18d1147"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.71-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
