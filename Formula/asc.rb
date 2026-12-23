# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.6'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.6/asc_7.21.6_macOS_arm64'
      sha256 'd764f097725fdfe570d0cf300b9e6adf0f2a4965f4a133a5afe3849cfcb61219'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.6/asc_7.21.6_macOS_amd64'
      sha256 '6a78a802d608d4af09aca87ceaa0dda06ff03e09a4fff042594b1bcd67d17140'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.6_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.6_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
