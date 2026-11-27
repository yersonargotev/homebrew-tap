class Packy < Formula
  desc "AI coding workflow installer"
  homepage "https://github.com/yersonargotev/packy"
  version "0.2.38"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.38/packy_v0.2.38_darwin_arm64.tar.gz"
      sha256 "2010a400d979aab3b53e629b5b1a8dc3f8a0bf48e2a4bf34ca976c8b7ef4d30d"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.38/packy_v0.2.38_darwin_amd64.tar.gz"
      sha256 "18861323a9df87960bfa4619c3e015b91d63a63bfade073f84d0bc36733a361d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.38/packy_v0.2.38_linux_arm64.tar.gz"
      sha256 "19cf93840d26960f7f679c9b660145b2bf1aed15b9aab9862bba98064e592b45"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.38/packy_v0.2.38_linux_amd64.tar.gz"
      sha256 "6b38d833b017c30bf0a3f283fc03ff238d4f3b60c3acd7bb5cd6bc59dd6319a5"
    end
  end

  def install
    bin.install "packy"
  end

  test do
    system "#{bin}/packy", "--version"
  end
end
