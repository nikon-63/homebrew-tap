class Trustssh < Formula
  desc "SSH login broker for short-lived OpenSSH user certificates using AWS Cognito and Lambda"
  homepage "https://github.com/nikon-63/TrustSSH"
  version "1.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.3.0/trustssh_Darwin_arm64.tar.gz"
      sha256 "986eaab6cff8dee855197b11eb4da50b4a70cb88da0f92d7a9474356a9ac14ed"
    else
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.3.0/trustssh_Darwin_x86_64.tar.gz"
      sha256 "ae695bbe449b8bd6b010522a614ef0888c410986712df7b01fdf43cbc376db1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.3.0/trustssh_Linux_arm64.tar.gz"
      sha256 "7a78f99cd4959d912d6043fd577799b2ac6c66fd8149335a194cee9687a3b7ac"
    else
      url "https://github.com/nikon-63/TrustSSH/releases/download/1.3.0/trustssh_Linux_x86_64.tar.gz"
      sha256 "b378236f08861c4463dd8823f4459d587a58a62a353c6971042ccb4076d2b3c0"
    end
  end

  def install
    bin.install "trustssh"
  end

  test do
    assert_match "trustssh", shell_output("#{bin}/trustssh")
  end
end
