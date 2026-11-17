cask "pidesk" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.11"
  sha256 arm:   "380093cd6c5a0d0ddc55ead477e220e2bd2e068a1a3e6241caa1e9b007c672d0",
         intel: "52edb8e1947afaff70cbeee377292c29cb0b47bc8f3400bfef0e01cb501eb56e"

  url "https://github.com/RaiderWang/pidesk/releases/download/v#{version}/PiDesk_#{version}_#{arch}.dmg"
  name "PiDesk"
  desc "GUI desktop companion for oh-my-pi (omp)"
  homepage "https://github.com/RaiderWang/pidesk"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "PiDesk.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/PiDesk.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.raiderwang.pidesk",
    "~/Library/Caches/com.raiderwang.pidesk",
    "~/Library/Preferences/com.raiderwang.pidesk.plist",
    "~/Library/Saved Application State/com.raiderwang.pidesk.savedState",
  ]
end
