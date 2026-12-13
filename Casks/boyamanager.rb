cask "boyamanager" do
  version "0.2.0"
  sha256 "dad3a32b3f3c2b09fdc19bf3c52c5c6a3cdaf777aadb91121edecbd5c57ae3bf"

  url "https://github.com/bn-l/boyamanager/releases/download/v#{version}/BoyaManager_#{version}.dmg"
  name "BoyaManager"
  desc "Menu bar app for the BOYA mini 2 wireless mic"
  homepage "https://github.com/bn-l/boyamanager"

  depends_on macos: :sequoia

  app "BoyaManager.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/BoyaManager.app"]
  end
end
