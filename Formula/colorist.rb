class Colorist < Formula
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
    # Install into python@3.11's site-packages (not an isolated virtualenv), so `import colorist` works.
    system python3, "-m", "pip", "install", *std_pip_args(build_isolation: true), "."
  end

  test do
    system python3, "-c", "from colorist import Color; print(f'{Color.GREEN}ok{Color.OFF}')"
  end
end
