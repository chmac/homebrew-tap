class TmGatus < Formula
  desc "Checks Time Machine status and reports it to Gatus"
  homepage "https://github.com/chmac/tm-gatus"
  version "0.2.0"
  license "GPL-3.0-only"

  on_arm do
    url "https://github.com/chmac/tm-gatus/releases/download/v0.2.0/tm-gatus_v0.2.0_darwin_arm64.tar.gz"
    sha256 "96f21f74edebb2609cd30c8cfc42dd530df7799d8401f2537e167e03ed7f5454"
  end

  on_intel do
    url "https://github.com/chmac/tm-gatus/releases/download/v0.2.0/tm-gatus_v0.2.0_darwin_amd64.tar.gz"
    sha256 "4c34a75cf597b49066362753f1466a37aa2d1b6fc887211fa1d31ec50d3d0312"
  end

  def install
    bin.install "tm-gatus"
  end

  def caveats
    <<~EOS
      To set up, run:
        tm-gatus init
        tm-gatus install

      Before uninstalling, remove the hourly launch agent:
        tm-gatus disable
        brew uninstall tm-gatus
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tm-gatus --version")
  end
end
