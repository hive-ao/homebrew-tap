# brave-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/brave-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class BraveMcp < Formula
  desc "Brave Search 웹·뉴스·이미지·동영상 검색, 자동완성·맞춤법·요약·지역 장소 조회와 범용 api를 MCP 툴 11개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/brave-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/brave-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "bf1c8f272e655abd2f12ac00eeaf49bf470031b9c36d44e565b1169c80286697"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/brave-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "22a73c60554f79b9a38ac53440ddab3718944a796ebb9b7dde97f224511df18f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/brave-mcp-v0.16.0-linux-arm64.tar.gz"
      sha256 "baa77a9d97cd552d275468c9f2d645181c69bfa0ed2141dbc8b9f93bc8a2b830"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/brave-mcp-v0.16.0-linux-amd64.tar.gz"
      sha256 "8689a818cea53a545fa86c50a43cf364a343173cecdb09d27d3d6c859e79956f"
    end
  end

  def install
    bin.install "brave-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/brave-mcp", "config", "schema"
  end
end
