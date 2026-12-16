# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.19.2'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.19.2/asc_7.19.2_macOS_arm64'
      sha256 '88d890b5acfc48087aac3b727f4a01f1bcacaa41e2a5f6c1594898abd59a894d'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.19.2/asc_7.19.2_macOS_amd64'
      sha256 'ceabdb0c1d4863a9004a2ac133ad68d80cb6fadd85a3688a7340a2b39cc5d1dd'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.19.2_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.19.2_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
