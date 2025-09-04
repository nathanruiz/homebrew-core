class WlRecorder < Formula
  desc "A simple Wayland screen recorder"
  homepage "https://github.com/ammen99/wl-recorder"
  url "https://github.com/ammen99/wl-recorder/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "d4e1c1b1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e1c1e"
  license "MIT"

  depends_on "meson" => :build
  depends_on "ninja" => :build
  depends_on "ffmpeg" # This will install the necessary libav libraries
  depends_on "pulseaudio"

  def install
    system "meson", "build", "--prefix=#{prefix}", "--buildtype=release"
    system "ninja", "-C", "build"
    system "ninja", "-C", "build", "install"
  end

  test do
    system "#{bin}/wf-recorder", "--version"
  end
end
