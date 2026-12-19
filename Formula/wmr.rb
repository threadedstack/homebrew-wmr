class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.111/wmr-0.0.111-macos-arm64"
  version "0.0.111"
  sha256 "caded5ea5d3e1db62f131098420cf6b4403e6234a005a185d11688ec5c45af84"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.111-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
