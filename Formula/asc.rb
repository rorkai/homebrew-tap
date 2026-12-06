# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "A fast, AI-agent friendly CLI for App Store Connect"
  homepage 'https://github.com/rorkai/App-Store-Connect-CLI'
  version '7.14.0'
  license 'MIT'

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.14.0/asc_7.14.0_macOS_arm64'
      sha256 'b52aed7d3aa89804d2622d4c1d2ea64e74fdb8c6bf99e0cbab85ee810fc2d153'
    else
      url 'https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.14.0/asc_7.14.0_macOS_amd64'
      sha256 '2ddb2375df1ba07249ee17069e95467969d6fcd9bf677ea69e7849ffddd8ce2f'
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install 'asc_7.14.0_macOS_arm64' => 'asc'
    else
      bin.install 'asc_7.14.0_macOS_amd64' => 'asc'
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
