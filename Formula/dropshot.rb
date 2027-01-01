class Dropshot < Formula
  desc "Generate and compare images, video and audio with Dropshot AI Studio"
  homepage "https://github.com/jiro-developers/dropshot-cli"
  url "https://github.com/jiro-developers/dropshot-cli/releases/download/v0.1.0-rc.1/dropshot-cli-0.1.0-rc.1.tgz"
  sha256 "b15eeacff29c11a40c5a50a199e1c2f6685ede6bd4abe745fca20156300f4a9a"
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
    libexec.install Dir["*.js"], "node_modules", "package.json", "skills", "LICENSE"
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
