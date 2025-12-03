cask "snap" do
  version "1.1.0"
  sha256 "a0cbc6168a37c30fcf98c669b55e37d364612949fb52826bb54228ff36fdad12"

  url "https://github.com/CourageResearch/snap/releases/download/v#{version}/Snap.zip"
  name "Snap"
  desc "Windows-style window snapping for macOS"
  homepage "https://github.com/CourageResearch/snap"

  app "Snap.app"

  postflight do
    system "xattr", "-cr", "#{appdir}/Snap.app"
  end

  zap trash: [
    "~/Library/Preferences/com.local.snap.plist",
  ]
end
