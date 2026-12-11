# telegram-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/telegram-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class TelegramMcp < Formula
  desc "텔레그램 봇 API(보내기·편집·전달·고정·업데이트·웹훅·채팅·파일)와 사용자 계정 API(MTProto — 대화·메시지 읽기·보내기·검색·연락처), 범용 api 툴을 MCP 툴 29개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/telegram-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/telegram-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "8c69f560d638599444075fd65ad6d19bf77c7d22250253c9ebdd6bbd8027001f"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/telegram-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "cff9be6331330973e6f7d789ae811bed879cfc6281abbc7da3ba957652c6cdf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/telegram-mcp-v0.16.0-linux-arm64.tar.gz"
      sha256 "0f0fa8fccc5d1cf42944ddefb02ab98f878bed58eecff60153a52328b31e07e9"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/telegram-mcp-v0.16.0-linux-amd64.tar.gz"
      sha256 "48a6c3ac17461dff0ff831d1dd6aae5d5da03648f2334320f2b0865e797a0257"
    end
  end

  def install
    bin.install "telegram-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/telegram-mcp", "config", "schema"
  end
end
