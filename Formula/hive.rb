# 하이브 Homebrew formula — scripts/release/brew-formula.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 탭 저장소(hive-ao/homebrew-tap)의 Formula/hive.rb로 올린다. 직접 고치지 않는다.
class Hive < Formula
  desc "claude 세션을 여럿 띄워 일을 나누고 웹 화면으로 관제하는 하이브"
  homepage "https://github.com/hive-ao/hive-releases"
  version "0.1.43"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.43/hive-v0.1.43-darwin-arm64.tar.gz"
      sha256 "bb342b27853bcc6c54f3ca7459ba06f8ee7d64b753606c182f0bab774a9d7c89"
    end
    on_intel do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.43/hive-v0.1.43-darwin-amd64.tar.gz"
      sha256 "3d1907ee2f9cc92e9cb34bfb4ef368abff2acbae47b23bbfe9687772961e0089"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.43/hive-v0.1.43-linux-arm64.tar.gz"
      sha256 "97238df3da61e8a7f6bbb4c1d6e151e86a6ff4a7805456ff11220906b254cbdf"
    end
    on_intel do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.43/hive-v0.1.43-linux-amd64.tar.gz"
      sha256 "f8314acafea9b451291d43b7703d8c5a11d1e3812021ac3af40aed65fc0ea3d3"
    end
  end

  # homebrew-core에 Apache Hive가 `hive`라는 이름으로 있다 — `brew install hive`는 그쪽을 깐다.
  # 이 formula는 `brew install hive-ao/tap/hive`로만 깐다.
  depends_on "tmux"

  conflicts_with "hive", because: "Apache Hive도 `hive` 명령을 설치한다"

  def install
    bin.install "hive", "hivectl"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      서비스 등록·기동은 설치 뒤 한 번:
        hive install
      올리기는 brew가 한다(하이브 업데이터는 바이너리를 바꾸지 않는다):
        brew upgrade hive-ao/tap/hive && hivectl system restart
      지우기: hive uninstall 뒤 brew uninstall hive-ao/tap/hive
      claude는 따로 설치한다(tmux는 brew가 함께 깐다).
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/hive version")
  end
end
