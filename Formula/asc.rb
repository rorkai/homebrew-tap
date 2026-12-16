# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.19.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.19.1/asc_7.19.1_macOS_arm64'
      sha256 'fee9b1972cd785d7402cc8220eed37a4f0f5e3208a3ed0c514b2338504f344a0'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.19.1/asc_7.19.1_macOS_amd64'
      sha256 '212b58d8e9f864e29e425bdd3b8cf0344d9fe1990bca52539fa04470574daa98'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.19.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.19.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
