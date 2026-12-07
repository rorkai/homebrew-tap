# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.16.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.16.0/asc_7.16.0_macOS_arm64'
      sha256 '04e9de1cedb3f9fd848124264f7ee3cf3f1bfcdc001c9bbf987e5476d09da23c'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.16.0/asc_7.16.0_macOS_amd64'
      sha256 '26514b5db3fb0194f5798de8f1d6da899fa1d74c2bc65f36d4cd82e7117b86b0'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.16.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.16.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
