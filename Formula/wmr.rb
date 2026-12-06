class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.79/wmr-0.0.79-macos-arm64"
  version "0.0.79"
  sha256 "ee493fd5fa29808fe7425389097d827f152aa8d4a3f5d46128a546e5cee8d853"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.79-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
