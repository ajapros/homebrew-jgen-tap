# Generated with JReleaser 1.27.0 at 2026-12-03T13:36:40.612620369Z
# Custom stm-cli formula: JReleaser's java-binary template plus the man page and shell completions.

class StmCli < Formula
  desc "Render and inspect Chenile state machine (STM) definitions from the command line"
  homepage "https://github.com/ajapros/stm-cli"
  url "https://github.com/ajapros/stm-cli/releases/download/1.0.2/stm-cli-1.0.2.zip"
  version "1.0.2"
  sha256 "271de1301187c378ed36c62be14eacf8d6b9dd3d665dab4cdaceb2bc1a79078a"
  license "MIT"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/stm-cli" => "stm-cli"
    man1.install libexec/"man/man1/stm-cli.1"
    bash_completion.install libexec/"completions/stm-cli.bash" => "stm-cli"
    zsh_completion.install libexec/"completions/_stm-cli"
    fish_completion.install libexec/"completions/stm-cli.fish"
  end

  test do
    output = shell_output("#{bin}/stm-cli --version")
    assert_match "1.0.2", output
  end
end
