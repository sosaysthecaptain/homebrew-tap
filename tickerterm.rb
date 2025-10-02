class Tickerterm < Formula
  desc "TickerTerm CLI tool for trading and market data"
  homepage "https://github.com/sosaysthecaptain/homebrew-tap"
  url "https://registry.npmjs.org/tickerterm-cli/-/tickerterm-cli-0.1.0.tgz"
  sha256 "0b6d165b3afb4cc7ff75ca5913cc415521cacd3696f5040a171ed8e17739200a"
  license "ISC"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/tickerterm", "--version"
  end
end
