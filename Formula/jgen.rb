# Generated with JReleaser 1.27.0 at 2026-12-03T13:47:06.836870089Z
# Custom JGen formula: JReleaser's java-binary template plus the man page and shell completions.

class Jgen < Formula
  desc "Blueprint-driven code generator for Chenile, and for anything else that is text"
  homepage "https://jgen.chenile.org"
  url "https://github.com/rajakolluru/chenile-gen/releases/download/2.5.3/jgen-2.5.3.zip"
  version "2.5.3"
  sha256 "4f3d24b6069d53da7458017cde3667b343d192d33048a31f878cc5b750dabfce"
  license "MIT"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jgen" => "jgen"
    man1.install libexec/"man/man1/jgen.1"
    bash_completion.install libexec/"completions/jgen.bash" => "jgen"
    zsh_completion.install libexec/"completions/_jgen"
    fish_completion.install libexec/"completions/jgen.fish"
  end

  test do
    output = shell_output("#{bin}/jgen --version")
    assert_match "2.5.3", output
  end
end
