class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.91/wmr-0.0.91-macos-arm64"
  version "0.0.91"
  sha256 "420428bf86608cf89325487fd92ebc946eff0a1aebfbccde0a8b44683df62257"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.91-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
