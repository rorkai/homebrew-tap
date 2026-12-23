# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.22.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.22.0/asc_7.22.0_macOS_arm64'
      sha256 'a02af7f7ca204bfe381ec55032b172b3ede4b41034a5f48d1aacfbedc083043d'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.22.0/asc_7.22.0_macOS_amd64'
      sha256 '2091cc2afce7a6787d4d19a1696eee53c331231c9f9de74c5d462a1c86494eb4'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.22.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.22.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
