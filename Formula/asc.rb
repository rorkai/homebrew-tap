# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.18.2'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.2/asc_7.18.2_macOS_arm64'
      sha256 'ddbb0c90281078ced8cf91cacc83c595805a3b199dbb088b361af7d1bbaf699e'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.2/asc_7.18.2_macOS_amd64'
      sha256 '85f336b51d7c0dffeb17fefccfa1ee78522c42a1f2f5fd60963bd5bc43cef15b'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.18.2_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.18.2_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
