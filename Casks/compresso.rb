cask "compresso" do
  version "3.0.0-zh"

  on_arm do
    url "https://github.com/hansai-art/compressO/releases/download/v#{version}/CompressO_3.0.0_aarch64.dmg"
    sha256 "3a3a68b2194b499de33fc4730e3f472aac82e540b9c11b18c31195781ae596e0"
  end

  name "CompressO 臺灣中文版"
  desc "將任何影片／圖片壓縮到更小的體積（繁體中文介面）"
  homepage "https://github.com/hansai-art/compressO"

  depends_on macos: ">= :ventura"

  postflight do
    system "xattr", "-cr", "#{appdir}/CompressO.app"
  end

  app "CompressO.app"

  zap trash: [
    "~/Library/Application Support/com.compresso.app",
    "~/Library/Caches/com.compresso.app",
    "~/Library/Preferences/com.compresso.app.plist",
    "~/Library/Saved Application State/com.compresso.app.savedState",
  ]
end
