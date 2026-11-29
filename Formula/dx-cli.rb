require "language/node"

class DxCli < Formula
  desc "AI-native command-line tool for interacting with DX"
  homepage "https://docs.getdx.com/cli/"
  url "https://registry.npmjs.org/@get-dx/cli/-/cli-0.14.0.tgz"
  sha256 "ad55239315b68a000d6e6bcceb5f6eb1a3b8d97c9b2b9c67fca2b3ec617989d5"
  license "Apache-2.0"

  livecheck do
    url "https://registry.npmjs.org/@get-dx/cli"
    strategy :json do |json|
      json["dist-tags"]&.[]("latest")
    end
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args(prefix: libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/dx", "--help"
  end
end
