cask "mitsukey" do
  version "0.9.1"
  sha256 "aead4a7c6bf1be2bd734cf6c6920043632af1e67e4205e4d18bea622ca71c480"

  url "https://github.com/masakichi41/mitsukey/releases/download/v#{version}/Mitsukey-#{version}.zip"
  name "Mitsukey"
  desc "Japanese input method with live conversion"
  homepage "https://github.com/masakichi41/mitsukey"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Applications/Mitsukey Settings.app"
  input_method "Mitsukey.app"

  uninstall quit: [
    "dev.masakichi41.inputmethod.Mitsukey",
    "dev.masakichi41.inputmethod.Mitsukey.Settings",
    "dev.masakichi41.inputmethod.Mitsukey.Updater",
  ]

  zap trash: [
    "~/Library/Application Support/Mitsukey",
    "~/Library/Caches/dev.masakichi41.inputmethod.Mitsukey",
    "~/Library/Caches/dev.masakichi41.inputmethod.Mitsukey.Updater",
    "~/Library/HTTPStorages/dev.masakichi41.inputmethod.Mitsukey.Updater",
    "~/Library/Preferences/dev.masakichi41.inputmethod.Mitsukey.plist",
    "~/Library/Preferences/dev.masakichi41.inputmethod.Mitsukey.Settings.plist",
  ]

  caveats <<~EOS
    Mitsukeyアプリを開き、「入力ソースに追加」の「追加」を押してください

    アンインストールの手順
      1. Mitsukeyアプリの「一般」で「アンインストール…」を押す
      2. brew uninstall mitsukey を実行する
  EOS
end
