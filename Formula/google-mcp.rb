# google-mcp Homebrew formula — go-mcp-server의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소의 Formula/google-mcp.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GoogleMcp < Formula
  desc "구글 워크스페이스 지메일·챗·캘린더·드라이브·킵과 범용 api를 MCP 툴 70개로 노출"
  homepage "https://github.com/hive-ao/go-mcp-server"
  version "0.18.0"
  license "MIT"

  # MCP 서버는 짝 CLI를 서브프로세스로 불러 일한다 — CLI가 없으면 툴을 못 부른다.
  depends_on "hive-ao/tap/google-cli"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.18.0/google-mcp-v0.18.0-darwin-arm64.tar.gz"
      sha256 "78e42bf8fbf4e76933b16795773dd5e9b400cdfede215a3ec7b5fb9eb5efad62"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.18.0/google-mcp-v0.18.0-darwin-amd64.tar.gz"
      sha256 "cb1bbf2244263e3d0eec97ddb434a71da7826ab69c426a6a7c37d9315a725f1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.18.0/google-mcp-v0.18.0-linux-arm64.tar.gz"
      sha256 "939607280dadb385fc6ffc22fdc444b9019905befa3364ea35dc0b0d48383724"
    end
    on_intel do
      url "https://github.com/hive-ao/go-mcp-server/releases/download/v0.18.0/google-mcp-v0.18.0-linux-amd64.tar.gz"
      sha256 "af35080eeca4e2406f5a235ad6b57b541d3459b768f5238a2fc4e07797e35796"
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
