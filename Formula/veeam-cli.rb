class VeeamCli < Formula
  desc "Unified CLI for Veeam Backup products (VBR, ONE, VSPC, VRO, K10)"
  homepage "https://github.com/wyre-technology/veeam-cli"
  url "https://registry.npmjs.org/@wyre-technology/veeam-cli/-/veeam-cli-1.0.0.tgz"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/veeam"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/veeam --help")
  end
end
