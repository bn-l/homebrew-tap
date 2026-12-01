cask "dynio" do
  version "1.11.0"

  on_arm do
    sha256 "c43a20b01ef10e4021e916f3eae08cbfc8d49ded2c20918d7d2ee87fe8a62c8e"
    url "https://github.com/bn-l/dynio/releases/download/dynio-v#{version}/dynio_#{version}_aarch64.dmg"
  end

  on_intel do
    sha256 "65e31deda944fd6cf6d5832e717cad4b7d38f963c9f26ef61dd89917c762bae1"
    url "https://github.com/bn-l/dynio/releases/download/dynio-v#{version}/dynio_#{version}_x64.dmg"
  end

  name "Dynio"
  desc "Wrap any CLI command in a spotlight-like omnibar"
  homepage "https://github.com/bn-l/dynio"

  app "dynio.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-d", "com.apple.quarantine", "#{appdir}/dynio.app"]
  end
end
