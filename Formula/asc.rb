# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.3'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.3/asc_7.21.3_macOS_arm64'
      sha256 '155ca583b126306219e06d8f97a36d22b36916db5a15244b5186c3528399c562'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.3/asc_7.21.3_macOS_amd64'
      sha256 'cf1ce5946a80e6c23291d7ea7130f458d1b5e0d331f26d8ab26bbfe01877fcf8'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.3_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.3_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
