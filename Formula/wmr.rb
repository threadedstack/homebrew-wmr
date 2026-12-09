class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.88/wmr-0.0.88-macos-arm64"
  version "0.0.88"
  sha256 "7ab69f88c122547e390a4320a3ac7a8439de31bb60c221096f6272945d86f156"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.88-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
