class Packy < Formula
  desc "AI coding workflow installer"
  homepage "https://github.com/yersonargotev/packy"
  version "0.2.40"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.40/packy_v0.2.40_darwin_arm64.tar.gz"
      sha256 "dbb9714bca8cf7546efc68baced234252fac28cc3615e7dbd32ad14998dbab29"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.40/packy_v0.2.40_darwin_amd64.tar.gz"
      sha256 "62c8aefbca95363112f7293566c99ac2476cb61dc8ebf519f69bd4caf38f0b31"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.40/packy_v0.2.40_linux_arm64.tar.gz"
      sha256 "006248a092128f26c4ad3d8337f51a4c8d31005385defc2de34de1721f6b3abf"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.40/packy_v0.2.40_linux_amd64.tar.gz"
      sha256 "5a2d9436f7140999441c8a53ceab53e9841c30fe77aa4bb77c7dc7c46ddb2513"
    end
  end

  def install
    bin.install "packy"
  end

  test do
    system "#{bin}/packy", "--version"
  end
end
