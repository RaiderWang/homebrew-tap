cask "power-editor" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "f144ec5405909c799b65f3aa4fdcc93ac1e37505bfbddd7cbe5cbca0db8a2360",
         intel: "f8143b14d7587ea6ab99b07802dfd0b06158f07b663cc49458b208b5a800ca6a"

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
