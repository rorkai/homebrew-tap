# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.23.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.23.0/asc_7.23.0_macOS_arm64'
      sha256 'f2fce2d5a19ca4e8fac750436420d0f3533b799d3ae753e396605df1fc5fc47b'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.23.0/asc_7.23.0_macOS_amd64'
      sha256 '61c24f173f99015a30000236105adfa3a5830ebe66b1d582bbaa968fdf6dfcc5'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.23.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.23.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
