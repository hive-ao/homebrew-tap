# notion-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/notion-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class NotionMcp < Formula
  desc "Notion 검색·페이지·블록·데이터베이스·댓글·사용자 조회와 쓰기, 범용 api를 MCP 툴 28개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/notion-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/notion-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "e8f0683c189525a44efc7ad71cf5876b9b7b48261751a0df2f60fba4ebbfd033"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/notion-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "cab115fa65f87be3c2a18aacfeafed349e436db2d256fa88fdc51c46d2365a99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/notion-mcp-v0.16.0-linux-arm64.tar.gz"
      sha256 "3710211050b7cca6405c2f40d974ba3e9f3a64c5ed53197f5076997dab764b0e"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/notion-mcp-v0.16.0-linux-amd64.tar.gz"
      sha256 "90847e01f65eab82603c7eb61d9d5c266014d115583b5fbf03453f1a2e69126c"
    end
  end

  def install
    bin.install "notion-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/notion-mcp", "config", "schema"
  end
end
