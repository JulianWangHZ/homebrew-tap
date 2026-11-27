class TestidInject < Formula
  desc "Build-time accessibilityIdentifier injection for SwiftUI"
  homepage "https://github.com/JulianWangHZ/Swift-TestId-AutoInject"
  url "https://github.com/JulianWangHZ/Swift-TestId-AutoInject/releases/download/v0.1.0/testid-inject-0.1.0-macos-universal.tar.gz"
  sha256 "d12a291d9350f64deca0155af7cc5db8eda0fbfacb2aa6e63bf06340ec6f5db7"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "testid-inject"
  end

  test do
    assert_match "accessibilityIdentifier", shell_output("#{bin}/testid-inject --help")
  end
end
