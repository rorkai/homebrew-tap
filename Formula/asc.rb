# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.2'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.2/asc_7.21.2_macOS_arm64'
      sha256 'f37eefefbbc6ebcc4238fc01bc8f8d696c190a68939350c1aab97c7f6d5bfd44'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.2/asc_7.21.2_macOS_amd64'
      sha256 '4616d6688263907b684015e8b3ba68b891f0baad80b12ce061489b73befc8bc2'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.2_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.2_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
