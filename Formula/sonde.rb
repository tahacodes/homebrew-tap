class Sonde < Formula
  desc "Multi-layer network measurement for any connection"
  homepage "https://github.com/tahacodes/sonde"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-macos-arm64.tar.gz"
      sha256 "8f18e88ddb71059943428efc824f6b90e494f8f86a9440a9a3f7ff42e2306521"
    end
    on_intel do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-macos-x86_64.tar.gz"
      sha256 "2d7991182bf2a70f7ad4fbe613d181f3611a46dd38457d6c15694f1f29c3f727"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-linux-arm64.tar.gz"
      sha256 "3807433dce87f1d8765d80685988eae2f4edb0113ccd4d614d040a4c2efb6d93"
    end
    on_intel do
      url "https://github.com/tahacodes/sonde/releases/download/v0.1.0/sonde-linux-x86_64.tar.gz"
      sha256 "5d4f6da3b91ca274a9fef5c96f87da07e4651f9081a599fa6af475e36ed31f82"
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
