# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.12.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.12.0/asc_7.12.0_macOS_arm64'
      sha256 '4b462baa06dba54b9ce24f41d3f21faf7f335f0bb9203ba80ae530e3538807a5'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.12.0/asc_7.12.0_macOS_amd64'
      sha256 '377c162834f79b481a4242ec65aff38063208e095d78485ceb8f229dd249165b'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.12.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.12.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
