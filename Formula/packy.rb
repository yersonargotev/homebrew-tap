class Packy < Formula
  desc "AI coding workflow installer"
  homepage "https://github.com/yersonargotev/packy"
  version "0.2.39"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.39/packy_v0.2.39_darwin_arm64.tar.gz"
      sha256 "08499d3e4a563fe75ce0768491d8ba0ca1c5461b5632093f17a2271168aa86b7"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.39/packy_v0.2.39_darwin_amd64.tar.gz"
      sha256 "03d897b6f0ce75aac0a211eddf804a7a041a372feb84289f4490360c0bf6db9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.39/packy_v0.2.39_linux_arm64.tar.gz"
      sha256 "cc201dc3093d94f3ed88c473bbacd90f1d208d1a9a26cc9da53ef87122bc3db8"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.39/packy_v0.2.39_linux_amd64.tar.gz"
      sha256 "027416528fd9296ebe1097fa39481371db6e2aa36fc942b41c0a3e8c9a271801"
    end
  end

  def install
    bin.install "packy"
  end

  test do
    system "#{bin}/packy", "--version"
  end
end
