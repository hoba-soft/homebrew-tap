class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  version "1.8.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.8.0/hobalight_1.8.0_darwin_arm64.tar.gz"
    sha256 "396abe1a92cdb4462ddc7797865eabcc6df884fa80a23e120711c231bc2366fe"
  end

  on_intel do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.8.0/hobalight_1.8.0_darwin_amd64.tar.gz"
    sha256 "2ae075bf30922e220a31b691fdc471881ff328413468dbb6e8397f93e89b25e0"
  end

  def install
    bin.install "hobalight" => "hl"
  end

  test do
    assert_match "hl #{version}-", shell_output("#{bin}/hl --version")
    assert_equal ["hl"], bin.children.map { |path| path.basename.to_s }
    source = testpath/"source"
    source.mkpath
    (source/"note.txt").write "Homebrew backup test"
    ENV["HOBALIGHT_STORAGE"] = (testpath/"storage").to_s
    system bin/"hl", source
    assert_predicate testpath/"storage/hobalight.conf", :exist?
    assert_match "note.txt", shell_output("#{bin}/hl find note")
  end
end
