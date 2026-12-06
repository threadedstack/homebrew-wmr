class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.81/wmr-0.0.81-macos-arm64"
  version "0.0.81"
  sha256 "6475144afc24dbbd6cdc929461f80227b0c91c5723f639ed848f87ee263cfffc"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.81-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
