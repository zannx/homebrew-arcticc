class Arcticc < Formula
  desc "Compiler and interpreter with English and Slovenian syntax"
  homepage "https://github.com/zannx/ArcticC"
  url "https://github.com/zannx/ArcticC/releases/download/v2.2.0/ArcticC.2.2.0.nupkg"
  version "2.2.0"
  sha256 "7027183ddec07ad7b4c17a70578c527a3ec19528f7563d3416ce82e213dfede1"
  license "GPL-2.0-only"

  depends_on "unzip" => :build
  depends_on "dotnet@10"

  def install
    # Homebrew can stage .nupkg as an opaque file. Read the verified ZIP explicitly.
    system "unzip", "-q", cached_download.to_s, "tools/net10.0/any/*", "-d", "package"
    libexec.install Dir["package/tools/net10.0/any/*"]
    dotnet = Formula["dotnet@10"].opt_libexec
    (bin/"arcticc").write_env_script dotnet/"dotnet", %("#{libexec}/ArcticC.dll"), DOTNET_ROOT: dotnet
  end

  test do
    assert_equal "ArcticC #{version}", shell_output("#{bin}/arcticc --version").strip
    (testpath/"sum.arcticc").write "print(20 + 22);\n"
    assert_equal "42", shell_output("#{bin}/arcticc run sum.arcticc").strip
  end
end
