# weather-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/weather-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class WeatherMcp < Formula
  desc "Open-Meteo 날씨 예보·대기질·과거 관측·지명 찾기와 범용 api를 MCP 툴 5개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.16.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/weather-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/weather-mcp-v0.16.0-darwin-arm64.tar.gz"
      sha256 "3a77c661d8e14637af3d2808f92a67abe683787072cfa5e52a33e9d683708f79"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/weather-mcp-v0.16.0-darwin-amd64.tar.gz"
      sha256 "519ca8da24535a78fe68ed770b257b85e4872c012a1544e04d9cba7a68856a1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/weather-mcp-v0.16.0-linux-arm64.tar.gz"
      sha256 "2008ccc8f5ba9d3868efda4a324365bf543fc5ff9306af5b223316fdad691413"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.16.0/weather-mcp-v0.16.0-linux-amd64.tar.gz"
      sha256 "51447ce9581214e26d8b0c62bc8e61ec4a4b54680462368b8345cebf0aeaa74f"
    end
  end

  def install
    bin.install "weather-mcp"
  end

  # MCP 실행 파일에는 --help가 없다(인자 없이 띄우면 stdio로 기다린다). config schema는 설정 없이 찍고 끝난다.
  test do
    system "#{bin}/weather-mcp", "config", "schema"
  end
end
