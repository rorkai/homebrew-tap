# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.27.1'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.27.1/asc_7.27.1_macOS_arm64'
      sha256 'f695942325f41221a0d43108027638b2887ca93ca6f80c378900e69ff8d809f2'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.27.1/asc_7.27.1_macOS_amd64'
      sha256 'cc7f59981304ff307a39aba7b347626a073fd245aa7c50d2c21ce0ba2c9275cc'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.27.1_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.27.1_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
