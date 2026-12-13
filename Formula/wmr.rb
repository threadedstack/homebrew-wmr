class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.106/wmr-0.0.106-macos-arm64"
  version "0.0.106"
  sha256 "917043909e72332bf0719c688c25e21075591b48eb70af5386af1c0e3520ce06"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.106-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
