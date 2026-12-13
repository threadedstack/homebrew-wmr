class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.105/wmr-0.0.105-macos-arm64"
  version "0.0.105"
  sha256 "6fa723af358342ee82bdd23e7b3855043c41cdc8183065904e65f4a1b0d7b78e"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.105-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
