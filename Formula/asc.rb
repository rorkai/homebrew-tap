# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.13.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.13.1/asc_7.13.1_macOS_arm64'
      sha256 '4416e6fb9cfc2dfbf4c5528b259bb13e182bcd41feae43b4aa261217cab9bec3'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.13.1/asc_7.13.1_macOS_amd64'
      sha256 'b9358ec7f7109cb20257482ba62a9ed7127e9624100eee737094c5fffd9b17e1'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.13.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.13.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
