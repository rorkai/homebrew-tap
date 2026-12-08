# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.16.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.16.1/asc_7.16.1_macOS_arm64'
      sha256 '2092ec94b3cd36fd9ac08713f8495be6ba8a5654b5308997767bb917d8537574'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.16.1/asc_7.16.1_macOS_amd64'
      sha256 '4d8b7a60e028e7dce6b3ac35eecfb6e9650d3f813567613218ef035435853fb6'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.16.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.16.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
