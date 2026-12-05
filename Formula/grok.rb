class Grok < Formula
  desc "Privacy-hardened fork of xai-org/grok-build"
  homepage "https://github.com/carmilea/grok-build"
  url "https://github.com/carmilea/grok-build/releases/download/fork-1.2.0-aliases-removed/grokzilla-1.2.0-macos-arm64.tar.gz"
  version "1.2.0"
  sha256 "88805a4a3848124c9798a943455c08283c9ba09eef89bc4249bbbac47c8014dd"
  license "Apache-2.0"

  depends_on arch: :arm64

  def install
    bin.install "grok"
  bin.install "gz"
  end

  def caveats
    <<~EOS
      This is carmilea/grok-build, a privacy-hardened fork of xai-org/grok-build:
      telemetry, product-event uploads, and startup phone-home requests are
      hard-disabled. See https://github.com/carmilea/grok-build for details.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grok --version")
  end
end
