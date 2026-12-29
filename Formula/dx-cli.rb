require "language/node"

class DxCli < Formula
  desc "AI-native command-line tool for interacting with DX"
  homepage "https://docs.getdx.com/cli/"
  url "https://registry.npmjs.org/@get-dx/cli/-/cli-0.15.0.tgz"
  sha256 "372ef85d3e9ea3b7520e5341d4681bcf20bcbc3bc6a74a802d227940c65cdbf4"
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
