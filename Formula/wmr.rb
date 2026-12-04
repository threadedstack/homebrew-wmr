class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.74/wmr-0.0.74-macos-arm64"
  version "0.0.74"
  sha256 "4266ce833bbe78071d1c079a24926033736336b8090ae27d6e1ccbb5c8ad4fce"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.74-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
