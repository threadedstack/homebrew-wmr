class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.77/wmr-0.0.77-macos-arm64"
  version "0.0.77"
  sha256 "9b820b1571f5cb748bb92980ed29780fdb2fc604b6bddf80d16e5d968461ee55"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.77-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
