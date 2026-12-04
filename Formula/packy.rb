class Packy < Formula
  desc "AI coding workflow installer"
  homepage "https://github.com/yersonargotev/packy"
  version "0.2.43"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.43/packy_v0.2.43_darwin_arm64.tar.gz"
      sha256 "e6f5c4ea66a8fc395ccb4c47318263689bbb693ddd99e9c945d2a62c9945d97b"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.43/packy_v0.2.43_darwin_amd64.tar.gz"
      sha256 "4ee2c2731693ea10d7264c5445fa2c473f4468da19d9595988ec24384d42d5a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.43/packy_v0.2.43_linux_arm64.tar.gz"
      sha256 "da98245744687fc959ebea7f620b58eb264083996bf9065e39e0aeb96882881e"
    else
      url "https://github.com/yersonargotev/packy/releases/download/v0.2.43/packy_v0.2.43_linux_amd64.tar.gz"
      sha256 "b1a7c36a16284e3c67864eacefda44701f76e3925f8b5f69ee13040a300059d7"
    end
  end

  def install
    bin.install "packy"
  end

  test do
    system "#{bin}/packy", "--version"
  end
end
