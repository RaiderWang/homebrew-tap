cask "power-editor" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "146a8d497190d99072ce8afe097d268e85760376bf93208cb7b58254e5640a0d",
         intel: "b1e72e2aab7dacbba9ffd7f1f79fe6fcbad1ec70efbe6c68903f8f4fa060ee7b"

  url "https://github.com/RaiderWang/power-editor/releases/download/v#{version}/Power.Editor_#{version}_#{arch}.dmg"
  name "Power Editor"
  desc "High-performance text editor optimized for large files"
  homepage "https://github.com/RaiderWang/power-editor"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Power Editor.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Power Editor.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.rickeditor.powereditor",
    "~/Library/Caches/com.rickeditor.powereditor",
    "~/Library/Preferences/com.rickeditor.powereditor.plist",
    "~/Library/Saved Application State/com.rickeditor.powereditor.savedState",
  ]
end
