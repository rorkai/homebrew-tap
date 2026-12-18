# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.20.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.20.0/asc_7.20.0_macOS_arm64'
      sha256 'ce19e2156420efccf98a349b34d39cc275d12ff6c18767a512677a30926433bb'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.20.0/asc_7.20.0_macOS_amd64'
      sha256 '54e9e1161357c1d1d2c85fb645c058ed1e4679b2b714a424de8cc77d23d000e9'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.20.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.20.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
