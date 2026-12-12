# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.18.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.0/asc_7.18.0_macOS_arm64'
      sha256 '624c5c3e304fe7a4e1f222cff8de9d5aece855c890d98c213d23d0fbd5bd0d1f'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.0/asc_7.18.0_macOS_amd64'
      sha256 '15cc5176acdde0100b75bd51e3980c590088004f9e3459963d938cad30642218'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.18.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.18.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
