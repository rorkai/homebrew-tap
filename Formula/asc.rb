# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.11.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.11.0/asc_7.11.0_macOS_arm64'
      sha256 '94cef97a3e9755ee51f3bddb7d9e91fe14c7f73d98fcdfa1096663ca422706df'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.11.0/asc_7.11.0_macOS_amd64'
      sha256 '6547ed254d892c447059e84c69d51f1a0ffb2526be42f5b82554a3d994fa7069'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.11.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.11.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
