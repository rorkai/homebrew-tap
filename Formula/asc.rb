# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.9.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.9.0/asc_7.9.0_macOS_arm64'
      sha256 'd7bd97ba03667244e13f282a54a8330884032d58e450b5b3d93f400bd373e74c'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.9.0/asc_7.9.0_macOS_amd64'
      sha256 'bb3a6079b3b4e7986c0560d0971e1d56059874f98fd604dbcaaf2fba55bb562b'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.9.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.9.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
