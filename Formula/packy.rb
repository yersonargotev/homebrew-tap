class Packy < Formula
  desc "AI coding workflow installer"
  homepage "https://github.com/yersonargotev/packy"
  version "0.2.42"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.42/packy_v0.2.42_darwin_arm64.tar.gz"
      sha256 "34e8464c0945c57b872dd10df1886400c627be3137106a2a3c1234037f0d5c46"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.42/packy_v0.2.42_darwin_amd64.tar.gz"
      sha256 "042a047aa0a63c7046845a05f52f2005172072a556fae3dbaef637dadd42b7f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.42/packy_v0.2.42_linux_arm64.tar.gz"
      sha256 "ae5faaa15fc6f3c6ce8219311471e11e4c224f77b2200633bbb90203e29b4256"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.42/packy_v0.2.42_linux_amd64.tar.gz"
      sha256 "9438777c5e0e713facdda0497c889a7273e0b3898656d602728c1287f25b08c6"
    end
  end

  def install
    bin.install "packy"
  end

  test do
    system "#{bin}/packy", "--version"
  end
end
