class SnowflakePt < Formula
  desc "WebRTC Pluggable Transport"
  homepage "https://github.com/tgragnato/snowflake/"
  url "https://github.com/tgragnato/snowflake.git",
    branch:   "main",
    revision: "0cd08f65b74a9c16fbd802f01948738817b1d3bc"
  version "20261204"
  license "BSD-3-Clause"

  livecheck do
    url "https://api.github.com/repos/tgragnato/snowflake/commits/main"
    strategy :json do |json|
      json["commit"]["committer"]["date"][0, 10].delete("-")
    end
  end

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ENV["GOPATH"] = buildpath
    system "go", "build", *std_go_args, "-o", bin/"snowflake_client", "./client"
    system "go", "build", *std_go_args, "-o", bin/"snowflake_proxy", "./proxy"
  end

  test do
    system "go", "test", "./..."
    system bin/"snowflake_client", "--help"
    system bin/"snowflake_proxy", "--help"
  end
end
