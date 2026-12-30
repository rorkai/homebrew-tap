# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.24.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.24.0/asc_7.24.0_macOS_arm64'
      sha256 'e6cc7da9e9bdd92936ad101ac91141a57ee7c56f6ffb3d7f705186a0b20230d8'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.24.0/asc_7.24.0_macOS_amd64'
      sha256 'f132028fef39c273534aa681e3ef186267d3dddd558b74b8af9a804a164c6b29'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.24.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.24.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
