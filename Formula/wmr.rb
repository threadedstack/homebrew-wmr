class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.78/wmr-0.0.78-macos-arm64"
  version "0.0.78"
  sha256 "a529ebc1e90367393b220aec4efc786a4a7362b1b7dcb8ae1aa9332626f66d1e"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.78-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
