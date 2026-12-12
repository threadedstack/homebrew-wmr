class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.102/wmr-0.0.102-macos-arm64"
  version "0.0.102"
  sha256 "c2c4ddb4e5a5081c63ca691a42131768f09a2ae795876a29c69263aa303e10ff"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.102-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
