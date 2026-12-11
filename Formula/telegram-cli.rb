# telegram-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/telegram-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class TelegramCli < Formula
  desc "텔레그램 봇 API(메시지·파일·채팅·웹훅)와 사용자 계정 API(MTProto"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/telegram/v0.1.0/telegram-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "3822a9b8630bcad1a741b36c75a76b05a639585234b7ab73dd47ac12547a21c4"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/telegram/v0.1.0/telegram-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "316e7e8c1aa4f26c150efe1d10eb729adf8e3e69b3bdfedaafbd7cfc683f96fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/telegram/v0.1.0/telegram-cli-v0.1.0-linux-arm64.tar.gz"
      sha256 "84e4910518ce8fe68ef658a2d26939337c4a86c722a0491a8913798ac052b4e4"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/telegram/v0.1.0/telegram-cli-v0.1.0-linux-amd64.tar.gz"
      sha256 "a4452fed96cfe1c05fc304576a5ec86512b9b14540ca625046a2c64ab324742e"
    end
  end

  def install
    bin.install "telegram-cli"
  end

  test do
    system "#{bin}/telegram-cli", "--help"
  end
end
