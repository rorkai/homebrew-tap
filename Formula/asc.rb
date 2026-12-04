# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.13.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.13.0/asc_7.13.0_macOS_arm64'
      sha256 'eb655dfcc75deb6afe47f23bfd7c11e4d3e69c6869691a6995d7ac13c1603a08'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.13.0/asc_7.13.0_macOS_amd64'
      sha256 'b113efcf15c26ef84e8f847ee8590f8973a84732734c69e669f69c12e490f38f'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.13.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.13.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
