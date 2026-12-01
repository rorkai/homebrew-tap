# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.10.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.10.0/asc_7.10.0_macOS_arm64'
      sha256 '8f32eb058577ec50f728a0d621e61718d74f37452a2944a8bf4740188173c385'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.10.0/asc_7.10.0_macOS_amd64'
      sha256 '15467feae6d77e36ff7f87c1b215a4f299d0b82524c2845a5b04f249b0385c39'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.10.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.10.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
