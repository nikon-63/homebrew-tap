class Trustssh < Formula
  desc "SSH login broker for short-lived OpenSSH user certificates using AWS Cognito and Lambda"
  homepage "https://github.com/nikon-63/TrustSSH"
  version "1.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.4.0/trustssh_Darwin_arm64.tar.gz"
      sha256 "357dc6f1e7d7ccbff27a31576ec48557bfed5815a05371d9c2dbc0ee24fa1d7c"
    else
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.4.0/trustssh_Darwin_x86_64.tar.gz"
      sha256 "d4fedb3e12320f40263324550fcaf090a947fc8ea3d47d717e1f8c0b51db0db7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.4.0/trustssh_Linux_arm64.tar.gz"
      sha256 "276da36e6f08f9f31741adb4ca1f455cbc45d7b4a5729facbd3e5207a14b4dc8"
    else
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.4.0/trustssh_Linux_x86_64.tar.gz"
      sha256 "16213930e7b3f9ac6019b34efce0116dbec988d8d99c8b6711a048425b103d24"
    end
  end

  def install
    bin.install "trustssh"
  end

  test do
    assert_match "trustssh", shell_output("#{bin}/trustssh")
  end
end
