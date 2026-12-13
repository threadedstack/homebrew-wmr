class Wmr < Formula
  desc "wmr: projects and machines"
  homepage "https://github.com/threadedstack/wmr-releases"
  url "https://github.com/threadedstack/wmr-releases/releases/download/v0.0.107/wmr-0.0.107-macos-arm64"
  version "0.0.107"
  sha256 "d97c408a349a2362d4c4ffb23a39f948dc89bfd93297d12ef89e71f964a236c0"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "wmr-0.0.107-macos-arm64" => "wmr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmr --version")
  end
end
