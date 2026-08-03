class Sonde < Formula
  desc "Multi-layer network measurement for any connection"
  homepage "https://github.com/tahacodes/sonde"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tahacodes/sonde/releases/download/v0.2.0/sonde-macos-arm64.tar.gz"
      sha256 "ef9a35ac3830a934bbb6b6b13f373046b7094e4139304bebbcd40838410cdc57"
    end
    on_intel do
      url "https://github.com/tahacodes/sonde/releases/download/v0.2.0/sonde-macos-x86_64.tar.gz"
      sha256 "d22bf06ac224a58275fa6e7e7c729cd798a47f660beb7e6aa5484e07becef1e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tahacodes/sonde/releases/download/v0.2.0/sonde-linux-arm64.tar.gz"
      sha256 "21df12103a9102d34de335f45456e7bee37e63f27f3b959308664d93993f3c47"
    end
    on_intel do
      url "https://github.com/tahacodes/sonde/releases/download/v0.2.0/sonde-linux-x86_64.tar.gz"
      sha256 "40bf0329038193ad0662dcc64934c4d86dfc771cad12804f95c610b28f88ef24"
    end
  end

  def install
    bin.install "sonde"
    pkgshare.install "sonde.example.yaml"
  end

  def caveats
    <<~EOS
      sonde runs on built-in defaults with no config. To customise, copy the
      example and edit it:
        cp #{opt_pkgshare}/sonde.example.yaml ./sonde.yaml

      L3 (ICMP) probing and interface pinning need elevated privileges; run
      those with sudo. Everything else runs unprivileged.
    EOS
  end

  test do
    assert_match "sonde", shell_output("#{bin}/sonde doctor")
  end
end
