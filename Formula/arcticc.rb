class Arcticc < Formula
  desc "Compiler and interpreter with English and Slovenian syntax"
  homepage "https://github.com/zannx/ArcticC"
  url "https://github.com/zannx/ArcticC/releases/download/v2.2.1/ArcticC.2.2.1.nupkg"
  version "2.2.1"
  sha256 "8e5e06415a76cd2e9ae5b0b46c85259889c6969390842c2ba831db646b5ffb06"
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
