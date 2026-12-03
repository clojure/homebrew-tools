class ClojureAT11281686 < Formula
  desc "The Clojure Programming Language"
  homepage "https://clojure.org"
  url "https://github.com/clojure/brew-install/releases/download/1.12.8.1686/clojure-tools-1.12.8.1686.tar.gz"
  mirror "https://download.clojure.org/install/clojure-tools-1.12.8.1686.tar.gz"
  sha256 "0615476c9e4f36212169653b7023a9a9703133c32c98d386b187bfb0c8f8d059"
  license "EPL-1.0"

  depends_on "rlwrap"

  uses_from_macos "ruby" => :build

  def install
    system "./install.sh", prefix
  end

  test do
    ENV["TERM"] = "xterm"
    system("#{bin}/clj -M -e nil")
    %w[clojure clj].each do |clj|
      assert_equal "2", shell_output("#{bin}/#{clj} -M -e \"(+ 1 1)\"").strip
    end
  end
end
