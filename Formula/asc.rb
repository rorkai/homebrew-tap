# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.17.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.17.0/asc_7.17.0_macOS_arm64'
      sha256 'd4b1339903739da1c4142de8306e9c70b078b94e406124ae454eb5cdae5ffcf3'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.17.0/asc_7.17.0_macOS_amd64'
      sha256 '208d730dda57b27cfcfc1f58b9cac8fdbe14194ab859bb2056b6b3cf98d967f0'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.17.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.17.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
