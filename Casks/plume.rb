cask "plume" do
  version "0.7.0"

  on_macos do
    on_arm do
      sha256 "499b8e39c02e75dca63fc6848811fe8d3163d1d819b47ffb1788a9def1a61a22"

      url "https://github.com/Axiome-Apps/Plume/releases/download/v#{version}/Plume_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "d0be7fa926cbe53c1199d7138ee7a5d5dc7dbcc3f55466e5de93e83907b5ace7"

      url "https://github.com/Axiome-Apps/Plume/releases/download/v#{version}/Plume_#{version}_x64.dmg"
    end

    app "Plume.app"

    postflight_steps do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Plume.app"]
    end

    zap trash: [
      "~/Library/Application Support/com.axiome.plume",
      "~/Library/Caches/com.axiome.plume",
      "~/Library/Preferences/com.axiome.plume.plist",
    ]
  end
  on_linux do
    sha256 "7fc487f5c8c0c7c41efdad9816aeaf84a8fc2f849a87b5a33cec5ee530e6e670"

    url "https://github.com/Axiome-Apps/Plume/releases/download/v#{version}/Plume_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "Plume_#{version}_amd64.AppImage", target: "Plume.AppImage"

    zap trash: [
      "~/.cache/com.axiome.plume",
      "~/.config/com.axiome.plume",
      "~/.local/share/com.axiome.plume",
    ]
  end

  name "Plume"
  desc "Modern, fast, and intelligent image compression desktop app"
  homepage "https://github.com/Axiome-Apps/Plume"
end
