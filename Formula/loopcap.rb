class Loopcap < Formula
  desc "Local proxy that meters LLM token spend and stops runaway agent loops"
  homepage "https://github.com/Loopcap/loopcap"
  url "https://registry.npmjs.org/loopcap/-/loopcap-0.2.0.tgz"
  sha256 "4b37ff79a47872baafed9ef308b67cbdb9dc8b6dff39aadab67c665d31ab2630"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "loopcap demo", shell_output("#{bin}/loopcap --help")

    # The demo uses LoopCap's built-in simulator and never calls a real provider.
    (testpath/"loopcap.config.yaml").write <<~YAML
      server:
        proxyPort: 47830
        dashboardPort: 47831
      storage:
        path: #{testpath}/loopcap.db
    YAML
    output = shell_output("#{bin}/loopcap demo --config #{testpath}/loopcap.config.yaml")
    assert_match "Breaker tripped as expected", output
  end
end
