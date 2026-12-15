# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.18.3'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.3/asc_7.18.3_macOS_arm64'
      sha256 '73d1ae8ce56f81dab00a709328278969c0651cafb3f4c034352f0361d78baca8'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.18.3/asc_7.18.3_macOS_amd64'
      sha256 'c4b9b02636533d94901980b65c2249cdaedebd55a3ae155a141ecc7c666f9f22'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.18.3_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.18.3_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
