class VeeamCli < Formula
  desc "Manage Veeam backup infrastructure from the command line"
  homepage "https://github.com/wyre-technology/veeam-cli"
  url "https://npm.pkg.github.com/download/@wyre-technology/veeam-cli/1.0.0"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args, "--registry=https://npm.pkg.github.com"
    bin.install_symlink libexec/"bin/veeam"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/veeam --help")
  end
end
