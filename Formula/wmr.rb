class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.108/wmr-0.0.108-macos-arm64"
  version "0.0.108"
  sha256 "fe2abd3302e8e94fd6060122a138de1e43a79be7a935a04d47ea64487c61b9c9"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.108-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
