class Colorist < Formula
  include Language::Python::Virtualenv

  desc "Make it easy and fast to print terminal messages in colors"
  homepage "https://github.com/jakob-bagterp/colorist-for-python"
  url "https://github.com/jakob-bagterp/colorist-for-python/releases/download/v1.9.0/colorist-1.9.0.tar.gz"
  sha256 "475a7ef29ca4fae32692d262d301d9c912f92bb2ba0be0c7e9a38608b77976d8"
  license "BSD-3-Clause"

  depends_on "python@3.11"

  def python3
    "python3.11"
  end

  def install
    venv = virtualenv_create(libexec, python3)
    venv.pip_install buildpath

    # Point python@3.11 at the virtualenv, so `import colorist` works without clashing with other formulae.
    site_packages = Language::Python.site_packages(python3)
    (prefix/site_packages/"homebrew-colorist.pth").write "#{libexec}/#{site_packages}\n"
  end

  test do
    system python3, "-c", "from colorist import Color; print(f'{Color.GREEN}ok{Color.OFF}')"
  end
end
