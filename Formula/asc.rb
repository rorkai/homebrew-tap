# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.25.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.25.0/asc_7.25.0_macOS_arm64'
      sha256 '50c7b62ace125223b80798ddd4370cf2f168854fec4043ecbc74bd1d70c8bdf0'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.25.0/asc_7.25.0_macOS_amd64'
      sha256 'cd6b456299e74640fa64166971d7eb7b8ccacbcfea6fc9d1de4df30e08deff29'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.25.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.25.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
