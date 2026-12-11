# m365-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/m365-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class M365Mcp < Formula
  desc "Microsoft 365 메일·캘린더·To Do·OneDrive·OneNote와 범용 Graph api를 MCP 툴 53개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/m365-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/m365-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "e4456b394bb27c0866431fa9205313dcc9d66e8395226a2a93a94bf065eb1e82"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/m365-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "7cae1b8f7cd2f955c3e37880877413de564ba88caea1acfb90ab00a810cc953b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/m365-mcp-v0.16.0-linux-arm64.tar.gz"
      sha256 "ac0c7f5d0c5b0a6bd3a5654e80d699bc2fa20bbd2abdcbaafdcd693ad333bf60"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/m365-mcp-v0.16.0-linux-amd64.tar.gz"
      sha256 "fd1fe3a2de75fd39efa2a990ea0ca735fcfdd7f4fd7243631eeb66832a8d4047"
    end
  end

  def install
    bin.install "m365-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/m365-mcp", "config", "schema"
  end
end
