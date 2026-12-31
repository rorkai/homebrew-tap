# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.26.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.26.0/asc_7.26.0_macOS_arm64'
      sha256 '23ce2aa4150ff80f21a0d9eb31f0dc8cf988782c53f6666408b200ae6ef56216'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.26.0/asc_7.26.0_macOS_amd64'
      sha256 '0d160f34a9dc9d33f9c520435b39a96e9e13864d371975511b9009289217e361'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.26.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.26.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
