# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.23.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.23.1/asc_7.23.1_macOS_arm64'
      sha256 '1ff2221867e5db6a16a7179343efa41640fbbc2b8ea7b650ada6ad3f71af1446'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.23.1/asc_7.23.1_macOS_amd64'
      sha256 '4b8fa043a6a3ca721b8d849420357f3121fbfa352c3ca8c7ea9b5eaa463fa73e'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.23.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.23.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
