# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.27.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.27.0/asc_7.27.0_macOS_arm64'
      sha256 '0b2ec136de8a6d731270c7ccf5078ba35f4392401e85c3754ef60256700aaf65'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.27.0/asc_7.27.0_macOS_amd64'
      sha256 '06637ab83751acbdaa01599f0c00faf50dbd56cf4f0b6dd8b63db387995c5969'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.27.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.27.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
