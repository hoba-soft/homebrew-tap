class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  version "1.6.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.6.0/hobalight_1.6.0_darwin_arm64.tar.gz"
    sha256 "4f3d1b1bef11c1b7ced8a4f830f81c9bda0480f1ba2357a9874d0939835a5d1e"
  end

  on_intel do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.6.0/hobalight_1.6.0_darwin_amd64.tar.gz"
    sha256 "78065d5b8d475c1fc127ee894eb335f2edcbff6f26eb69aae33dca64e6de5856"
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
