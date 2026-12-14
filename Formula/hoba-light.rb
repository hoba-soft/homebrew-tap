class HobaLight < Formula
  desc "Command-line backup tool"
  homepage "https://github.com/hoba-soft/hoba-light"
  url "https://github.com/hoba-soft/hoba-light/releases/download/v1.10.0/hobalight_1.10.0_darwin_arm64.tar.gz"
  version "1.10.0"
  sha256 "46ed34afe77edfe7d2a1ae6f8557ca7d37ae5b9f6593f4779832590603d4a616"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hobalight" => "hl"
  end

  test do
    assert_match "hl #{version}-", shell_output("#{bin}/hl --version")
    assert_equal ["hl"], bin.children.map { |path| path.basename.to_s }
    source = testpath/"source"
    source.mkpath
    (source/"note.txt").write "Homebrew backup test"
    repository = testpath/"storage"
    repository.mkpath
    config = repository/"hobalight.conf"
    config.write "directories: []\n"
    ENV["HOBALIGHT_CONFIG"] = config.to_s
    system bin/"hl", source
    assert_predicate repository/"objects", :directory?
    assert_predicate repository/"sessions/index.sqlite", :file?
    assert_match "note.txt", shell_output("#{bin}/hl find note")
  end
end
