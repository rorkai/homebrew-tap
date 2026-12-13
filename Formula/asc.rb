# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.18.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.1/asc_7.18.1_macOS_arm64'
      sha256 '6b6be9fea7a5e0542006b024985b438507c487d60c2bc57ff76e7464f087392c'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.1/asc_7.18.1_macOS_amd64'
      sha256 'f4c1ad1f3ed120c59b79ed93d6ab665a1b68305835fed03a0caabf5d5fb6fae4'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.18.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.18.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
