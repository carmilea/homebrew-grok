class Grok < Formula
  desc "Privacy-hardened fork of xai-org/grok-build"
  homepage "https://github.com/carmilea/grok-build"
  url "https://github.com/carmilea/grok-build/releases/download/fork-1.1.1/grokzilla-1.1.1-macos-arm64.tar.gz"
  version "1.1.1"
  sha256 "dea250a1944a71683aef59556509b189b765d54ae463cb32e2bb85d13e94b580"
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
