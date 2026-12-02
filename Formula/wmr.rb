class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.73/wmr-0.0.73-macos-arm64"
  version "0.0.73"
  sha256 "3018e6722a26afa2f0afeef9fb67e412064a609909b95164719f1bfe16f6117b"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.73-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
