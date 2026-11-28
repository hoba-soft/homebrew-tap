class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  version "1.4.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.4.0/hobalight_1.4.0_darwin_arm64.tar.gz"
    sha256 "58dc1136348655f80ad8c998126e6cfdadcab10ef84286de660c2fcc0309adee"
  end

  on_intel do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.4.0/hobalight_1.4.0_darwin_amd64.tar.gz"
    sha256 "4b8ed9d3f7af03ba92e19ce0f1e7ec4152cf8a04a0921fd126d814aa15b914fb"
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
