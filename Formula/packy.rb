class Packy < Formula
  desc "AI coding workflow installer"
  homepage "https://github.com/yersonargotev/packy"
  version "0.2.41"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.41/packy_v0.2.41_darwin_arm64.tar.gz"
      sha256 "c14e6a02335d9a3a0e4da0f6b8be4696895c999bf2f93bc7df1e2137dd9ddf9b"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.41/packy_v0.2.41_darwin_amd64.tar.gz"
      sha256 "0ec2406321ca50030ced237e831db5b7f919623ccdfe2b0f476a86076201584f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.41/packy_v0.2.41_linux_arm64.tar.gz"
      sha256 "6f397dea3cb2c01e3e78b353547203d69c1a06a0c5520755578e7cf62062573d"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.41/packy_v0.2.41_linux_amd64.tar.gz"
      sha256 "d7e65e523339952c0b9384c8732f16785e09ff0055cfac2927a81f11705ed45c"
    end
  end

  def install
    bin.install "packy"
  end

  test do
    system "#{bin}/packy", "--version"
  end
end
