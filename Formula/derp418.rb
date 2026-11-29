class Derp418 < Formula
  desc "Tailnet-only DERP relay with wildcard hosts and Let's Encrypt certificates"
  homepage "https://github.com/tgragnato/Derp418/"
  url "https://github.com/tgragnato/Derp418.git",
    branch:   "main",
    revision: "47828592d2cd2b05c3d55cda1265f269139f28c6"
  version "20261127"
  license "AGPL-3.0-only"

  livecheck do
    url "https://api.github.com/repos/tgragnato/Derp418/commits/main"
    strategy :json do |json|
      json["commit"]["committer"]["date"][0, 10].delete("-")
    end
  end

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ENV["GOPATH"] = buildpath
    system "go", "build", *std_go_args, "-o", bin/"derp418", "."
  end

  test do
    system bin/"derp418", "--version"
  end
end
