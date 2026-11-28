class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  version "1.3.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.3.0/hobalight_1.3.0_darwin_arm64.tar.gz"
    sha256 "2a5051f6b14d40ba904fbf65e959e6553c4bb30df4fc5e62ecb5c20e308c1d92"
  end

  on_intel do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.3.0/hobalight_1.3.0_darwin_amd64.tar.gz"
    sha256 "cab8dbf9844d85adc0ae459497dee944bc66b4e1f6612c0a799a58f85fd00630"
  end

  def install
    bin.install "hobalight", "hobalight-agent", "hobalight-storage", "hobalight-plugin-fs"
    bin.install_symlink bin/"hobalight" => "hl"
    doc.install "README.md", "LICENSE"
    pkgshare.install "configs", "docs"
  end

  test do
    assert_match "hobalight #{version}-", shell_output("#{bin}/hl --version")
    assert_predicate bin/"hobalight-plugin-fs", :executable?
    source = testpath/"source"
    source.mkpath
    (source/"note.txt").write "Homebrew backup test"
    ENV["HOBALIGHT_STORAGE"] = (testpath/"storage").to_s
    system bin/"hl", source
    assert_predicate testpath/"storage/store.yaml", :exist?
    assert_match "note.txt", shell_output("#{bin}/hobalight find note")
  end
end
