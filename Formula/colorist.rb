class Colorist < Formula
  include Language::Python::Virtualenv

  desc "Make it easy and fast to print terminal messages in colors"
  homepage "https://github.com/jakob-bagterp/colorist-for-python"
  url "https://github.com/jakob-bagterp/colorist-for-python/releases/download/v1.8.16/colorist-1.8.16.tar.gz"
  sha256 "1b3c66e5bab1742b2a4ae06be92db38270678297219332f6982aeedcf058f070"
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
