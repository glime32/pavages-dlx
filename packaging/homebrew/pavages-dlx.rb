class PavagesDlx < Formula
  desc "Tiling puzzle solver (pentominoes, Soma cube) with Dancing Links"
  homepage "https://github.com/glime32/pavages-dlx"
  url "https://github.com/glime32/pavages-dlx/releases/download/v1.1.0/pavages-dlx-1.1.0.tar.gz"
  sha256 "9bb1c8c04eab6133ca38d501a3733b44c6fc165f0f50af4d4632668747d98863"
  license "MIT"

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    assert_match "2 solution", shell_output("#{bin}/pavages 3x20")
  end
end
