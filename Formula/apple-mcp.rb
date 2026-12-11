# apple-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/apple-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class AppleMcp < Formula
  desc "맥 Mail·Notes·Calendar(osascript)와 iCloud 드라이브 조회·쓰기를 MCP 툴로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/apple-cli"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/apple-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "642c9c87f0e1b2b9294c489d4a87bb18868897d3c9ec68b428b39a35d8d2e325"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/apple-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "52410d2b633dfca80861db067fe153680772c6d9c45dd0383e55045aea8e3c7b"
    end
  end

  def install
    bin.install "apple-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/apple-mcp", "config", "schema"
  end
end
