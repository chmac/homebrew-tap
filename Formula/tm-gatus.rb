class TmGatus < Formula
  desc "Checks Time Machine status and reports it to Gatus"
  homepage "https://github.com/chmac/tm-gatus"
  version "0.1.0"
  license "GPL-3.0-only"

  on_arm do
    url "https://github.com/chmac/tm-gatus/releases/download/v0.1.0/tm-gatus_v0.1.0_darwin_arm64.tar.gz"
    sha256 "483034856a3bf3182893ac78fd88c651c2e74ae9e653ca05c74d896c95b7a25b"
  end

  on_intel do
    url "https://github.com/chmac/tm-gatus/releases/download/v0.1.0/tm-gatus_v0.1.0_darwin_amd64.tar.gz"
    sha256 "efd89954d96e98c1e9fbeee465fd7a99e05f1a37d77a14078a5f619598766276"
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
