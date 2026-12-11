# google-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/google-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GoogleMcp < Formula
  desc "구글 워크스페이스 지메일·챗·캘린더·드라이브·킵과 범용 api를 MCP 툴 70개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/google-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/google-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "a04e4e39c9bca934b88791eeee4becf69cc1012425957f4b6fd00819e54da2a6"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/google-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "7e5596dc34f4ef12b2426b0b985766d0b7b1d1b0ea682619987a7ba0408911d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/google-mcp-v0.16.0-linux-arm64.tar.gz"
      sha256 "56aadbf108fa4ef60feb1875e953354ec99b9e2cba19b9d274144c075154a69e"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/google-mcp-v0.16.0-linux-amd64.tar.gz"
      sha256 "4250afaa4d7b0aab8f69d6f3e7885a45be1a27b1712de26b5a31da48452f32c1"
    end
  end

  def install
    bin.install "google-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/google-mcp", "config", "schema"
  end
end
