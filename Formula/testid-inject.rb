class TestidInject < Formula
  desc "Build-time accessibilityIdentifier injection for SwiftUI"
  homepage "https://github.com/JulianWangHZ/Swift-TestId-AutoInject"
  url "https://github.com/JulianWangHZ/Swift-TestId-AutoInject/releases/download/v0.1.1/testid-inject-0.1.1-macos-universal.tar.gz"
  sha256 "22830ce2c5f0961ea66ee5c980dde67939bd8b30a86f4237be3bc75b4f4fdd50"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "testid-inject"
  end

  test do
    assert_match "accessibilityIdentifier", shell_output("#{bin}/testid-inject --help")
  end
end
