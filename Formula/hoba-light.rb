class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  version "1.5.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.5.0/hobalight_1.5.0_darwin_arm64.tar.gz"
    sha256 "8b23f3ed575b6f9fd46cae61ec9542fbcd2a036559d94d2efdcbd7c91478885a"
  end

  on_intel do
    url "https://github.com/hoba-soft/hoba-light/releases/download/v1.5.0/hobalight_1.5.0_darwin_amd64.tar.gz"
    sha256 "b4af75aa0d6a6846f11ec478d0dd227604602b2c5c7f41cf7d619faa3210bd30"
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
