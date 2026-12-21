# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.4'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.4/asc_7.21.4_macOS_arm64'
      sha256 '52811f63314373eaac0b6a3513bec064589f62c46b5b6d34a0e8dec552a02329'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.4/asc_7.21.4_macOS_amd64'
      sha256 '784646d19a2771ba887057e78ee90f6570cbe37f6b1661455e0468d4a0314b92'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.4_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.4_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
