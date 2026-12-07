cask "telephone" do
  version "1.6.0"
  sha256 "E1ACE5780782BDAD06883D84A0F72E8B7BF9A30FD6DF0D425595627B869D6784"

  url "https://github.com/dzaikos/Telephone/releases/download/#{version}/Telephone-#{version}.zip"
  name "Telephone"
  desc "SIP softphone for Mac"
  homepage "https://github.com/dzaikos/Telephone"

  auto_updates false
  depends_on macos: :sequoia

  app "Telephone.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Telephone.app"]
  end

  caveats <<~EOS
    Upgrading telephone may result in permission issues. You can reset permissions manually:
      tccutil reset Microphone com.tlphn.Telephone
  EOS

  uninstall quit: "com.tlphn.Telephone"

  zap trash: [
    "~/Library/Application Support/com.tlphn.Telephone",
    "~/Library/Preferences/com.tlphn.Telephone.plist",
  ]
end
