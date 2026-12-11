# apple-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/apple-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class AppleCli < Formula
  desc "맥의 메일·메모·캘린더(osascript)·iCloud 드라이브 읽기·쓰기(macOS 전용, 인증은 맥 권한)"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/apple/v0.1.0/apple-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "b362a31d7ea7b6b385bd3a3d49500666c8d44d88a5cc5b98e55fe97bfad0e3c4"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/apple/v0.1.0/apple-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "7a1e8db0e8dfbffededb0fa00f666b10f626fa50186fece5df11036145609430"
    end
  end

  depends_on :macos

  def install
    bin.install "apple-cli"
  end

  test do
    system "#{bin}/apple-cli", "--help"
  end
end
