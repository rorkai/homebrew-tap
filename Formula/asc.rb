# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.0/asc_7.21.0_macOS_arm64'
      sha256 '80b6a99b84d95ebecd67d3c3505fa536571ed544ce239da544424f9316bc24c4'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.0/asc_7.21.0_macOS_amd64'
      sha256 '22c2d493756b4f7ccac598038e3d42a1eba1244603aee5df3658e993dcdf9312'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
