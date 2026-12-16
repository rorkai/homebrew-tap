# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.19.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.19.0/asc_7.19.0_macOS_arm64'
      sha256 '7b21f7437c1eda289ced52341d99fa205704997b87fd5716b07e7feb83622b2c'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.19.0/asc_7.19.0_macOS_amd64'
      sha256 '4e8fd44bfd670d2f981f00cdb5b3f1d3af908d211781327c3a8579881843e57c'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.19.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.19.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
