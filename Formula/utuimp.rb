class Utuimp < Formula
  desc "Universal terminal user interface media player"
  homepage "https://github.com/tphx37/utuimp"
  license "GPL-3.0-or-later"
  version "5.0.0"
  depends_on "fontconfig"

  on_macos do
    on_arm do
      url "https://github.com/tphx37/utuimp/releases/download/v5.0.0/utuimp_darwin_arm64.tar.gz"
      sha256 "59774395c6e5671756cd1e8038e463dfda5343a88490adb61a1e91ccf6733954"
    end
    on_intel do
      url "https://github.com/tphx37/utuimp/releases/download/v5.0.0/utuimp_darwin_amd64.tar.gz"
      sha256 "21ffd3fa0c3396c5aed49a1fee4bb3e3940b7ac89a284b178eecae8ec71acbc6"
    end
  end

  on_linux do
    depends_on "gstreamer"
    depends_on arch: :x86_64
    url "https://github.com/tphx37/utuimp/releases/download/v5.0.0/utuimp_linux_amd64.tar.gz"
    sha256 "8c023b7dbddc1af1f7a80eebf971d533106009b6be37f66990cff13e400f258d"
  end

  def install
    bin.install "utuimp"
    prefix.install "NOTICE"
  end

  def caveats
    "For YouTube Music and SoundCloud: brew install yt-dlp ffmpeg\nFor Spotify Premium: brew install librespot"
  end
end
