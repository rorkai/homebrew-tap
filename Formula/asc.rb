# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.1/asc_7.21.1_macOS_arm64'
      sha256 'e11bfb6b81c3b214678a94efdb2aec3ad151c9d405ffe5069ae316f6af30b58f'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.1/asc_7.21.1_macOS_amd64'
      sha256 '7b9f05032354cad848d9dab187d795628d4ba1c5dfdc74743385115ac47c5c22'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
