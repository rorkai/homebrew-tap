# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.21.5'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.5/asc_7.21.5_macOS_arm64'
      sha256 '19c7de268c95de21244ab02f6be4d44e3afd5fa9a588d30fe7b159e6ea836a92'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.21.5/asc_7.21.5_macOS_amd64'
      sha256 'bb22275d59d721597c674ff7826500e899d3dcc3643c2a798af42e2c830cbeed'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.21.5_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.21.5_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
