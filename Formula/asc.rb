# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.22.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.22.1/asc_7.22.1_macOS_arm64'
      sha256 'b8aa01040db68a485610cee8c3d55e8fa731c7590124247dd270204f0749dd3f'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.22.1/asc_7.22.1_macOS_amd64'
      sha256 '7e5785c2201d0f2590128640286b4e4fd838c7f019746eeca8075333e351df31'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.22.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.22.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
