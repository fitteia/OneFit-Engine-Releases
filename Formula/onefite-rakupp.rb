require "shellwords"

class OnefiteRakupp < Formula
  desc "OneFit-Engine Raku command with the embedded Rakupp interpreter"
  homepage "https://github.com/fitteia/OneFit-Engine"
  url "https://github.com/fitteia/OneFit-Engine-Releases/releases/download/suite-0.9.12/onefite-rakupp-1.3.2-darwin-arm64.tar.gz"
  sha256 "d1986f39dae4a2552b137d75f58a280dc8c92ff8bfd0f69217f1d1c1dc1f5477"
  version "1.3.2"
  license "Artistic-2.0"

  depends_on arch: :arm64
  depends_on "gcc"
  depends_on macos: :sequoia
  depends_on "openssl@3"
  depends_on "perl"

  def install
    libexec.install "bin/onefite-rakupp", "bin/plot-go"
    pkgshare.install "defaults", "engine-sources", "build-info.txt"
    man1.install "man/onefite-rakupp.1"
    doc.install "licenses"

    engine = var/"onefite-rakupp"
    tool_path = [engine/"bin", libexec, Formula["gcc"].opt_bin, Formula["perl"].opt_bin, HOMEBREW_PREFIX/"bin"]
                .map { |path| Shellwords.escape(path.to_s) }.join(":")
    ssl_path = Shellwords.escape(Formula["openssl@3"].opt_lib.to_s)
    executable = Shellwords.escape((libexec/"onefite-rakupp").to_s)
    (bin/"onefite-rakupp").write <<~SH
      #!/bin/sh
      export PATH=#{tool_path}:"$PATH"
      export DYLD_FALLBACK_LIBRARY_PATH=#{ssl_path}:"${DYLD_FALLBACK_LIBRARY_PATH:-/usr/local/lib:/usr/lib}"
      exec #{executable} --ofe-path #{Shellwords.escape(engine.to_s)} "$@"
    SH
    chmod 0755, bin/"onefite-rakupp"
    bin.install_symlink "onefite-rakupp" => "onefite-raku++"
    bin.install_symlink "onefite-rakupp" => "ofepp"
  end

  def post_install
    engine = var/"onefite-rakupp"
    (engine/"etc/OFE/default").mkpath
    touch engine/"etc/package-layout"
    cp pkgshare/"defaults/makefile", engine/"etc/OFE/default/makefile"
    cp pkgshare/"defaults/aliases.json", engine/"etc/aliases.json"
    cp pkgshare/"defaults/META6.json", engine/"META6.json"
    system bin/"onefite-rakupp", "doctor", "--install", "--sources", pkgshare/"engine-sources", "--if-changed"
  end

  test do
    cli = Shellwords.escape((bin/"onefite-rakupp").to_s)
    assert_equal (var/"onefite-rakupp").to_s, shell_output("#{cli} path --src").strip

    alternate = testpath/"alternate root"
    alternate.mkpath
    assert_equal alternate.to_s,
                 shell_output("#{cli} path --src --ofe-path #{Shellwords.escape(alternate.to_s)}").strip

    (testpath/"linear.dat").write "1 3.1 0.1\n2 4.9 0.1\n3 7.2 0.1\n4 8.8 0.1\n5 11 0.1\n"
    command = [bin/"onefite-rakupp", "fit", "y(x,a:1,b:1)=a+b*x", "linear.dat", "--no-plot", "--workers=1"]
    assert_match(/^linear, 5, 9\.1,/, shell_output(command.map { |arg| Shellwords.escape(arg.to_s) }.join(" ")))
  end
end
