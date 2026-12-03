cask "pidesk" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "9d6b641252ddc57d2745ccc1d75cdf37105ab58778cc80cff33aa6b96fe51e4e",
         intel: "9c2b1fa2e19434f55985fd051dfceb63ecd24e23eb8c225e7d3f733dadb1a965"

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
