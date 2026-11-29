class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  version "1.7.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.7.0/hobalight_1.7.0_darwin_arm64.tar.gz"
    sha256 "038c0cfc181d05e6e5c73aee73b326ac0b85aeaedf86ebd35559ee56c8e9885a"
  end

  on_intel do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.7.0/hobalight_1.7.0_darwin_amd64.tar.gz"
    sha256 "4f72863966f0dbc91877d910bd3ad6860bc6a4a960aa96ebfebe9a61eace70c4"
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
