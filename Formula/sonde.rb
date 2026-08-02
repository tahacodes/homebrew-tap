class Sonde < Formula
  desc "Multi-layer network measurement for any connection"
  homepage "https://github.com/tahacodes/sonde"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-macos-arm64.tar.gz"
      sha256 "b33c2622dd59df63a44c626df90c72ba35b16b04a4c0f4ff189f0e5c1f52f8c3"
    end
    on_intel do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-macos-x86_64.tar.gz"
      sha256 "79bf7550526290cbfd63b84c84e99f695a1267939aa38d6d4c8409b8d6472f78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-linux-arm64.tar.gz"
      sha256 "07c1365a0f787b916c82115f8eb8ee648db74ab78b2eb526e437c7837c1633a3"
    end
    on_intel do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-linux-x86_64.tar.gz"
      sha256 "c5e305aa95fdfb0d5186a21a94b7baf8dcf20f0250cb450bdf9d1608f771bd5c"
    end
  end

  def install
    bin.install "sonde"
    pkgshare.install "sonde.example.zon"
  end

  def caveats
    <<~EOS
      Copy the example config and edit it:
        cp #{opt_pkgshare}/sonde.example.zon ~/.config/sonde.zon

      L3 (ICMP) probing and interface pinning need elevated privileges; run
      those with sudo. Everything else runs unprivileged.
    EOS
  end

  test do
    assert_match "sonde", shell_output("#{bin}/sonde doctor")
  end
end
