class Dropshot < Formula
  desc "Generate and compare images, video and audio with Dropshot AI Studio"
  homepage "https://github.com/jiro-developers/dropshot-cli"
  url "https://github.com/jiro-developers/dropshot-cli/releases/download/v0.1.0-rc.0/dropshot-cli-0.1.0-rc.0.tgz"
  sha256 "b5df13c8c894f2a36042b9825526658a56617b46b0a42704ecab5131a41d551d"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on "ffmpeg"
  depends_on "node"

  def install
    ENV.prepend_path "PATH", formula_opt_bin("node")
    system "npm", "ci", "--omit=dev", "--ignore-scripts", *std_npm_args(prefix: false)
    libexec.install Dir["*.js"], "node_modules", "package.json", "SKILL.md", "LICENSE"
    path = "#{formula_opt_bin("node")}:#{formula_opt_bin("ffmpeg")}:$PATH"
    (bin/"dropshot").write_env_script libexec/"cli.js", PATH: path
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/dropshot --version").strip
    ENV["HOME"] = testpath
    system bin/"dropshot", "setup", "codex"
    assert_match "dropshot models", (testpath/".agents/skills/dropshot-cli/SKILL.md").read

    image = test_fixtures("test.png")
    result = JSON.parse(shell_output("#{bin}/dropshot grid A=#{image} B=#{image} --out ."))
    assert_equal "\x89PNG".b, File.binread(result.fetch("gridFile"), 4)
  end
end
