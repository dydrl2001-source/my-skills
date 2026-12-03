# 외부 오픈소스 AI 도구 모음 (2026-12-03)

출처: [츄즈잇 릴스](https://www.instagram.com/reel/DgZ6UQEhiO9/). 소개된 10개를 공식 원본과 대조하여 서브모듈로 등록했다. 이후 LiteParse를 별도로 추가했다. 각 원본은 특정 커밋에 고정되어 있고, 자체 라이선스는 각 원본에서 확인한다. 앱 코드, 모델, 실행 환경 및 사용자 데이터는 개인 스킬 번들에 포함하지 않는다.

| 도구 | 원본 | 고정 커밋 | 유형 | 활용 |
|---|---|---|---|---|
| [superpowers](../vendor/ai-toolkit/superpowers) | [obra/superpowers](https://github.com/obra/superpowers) | [22f0b463e7](https://github.com/obra/superpowers/commit/22f0b463e7a5e579904dd6211a520321035526f7) | 스킬·플러그인 | 개발 계획 및 검수 |
| [yt-dlp](../vendor/ai-toolkit/yt-dlp) | [yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) | [74783ff0fa](https://github.com/yt-dlp/yt-dlp/commit/74783ff0fa868813bbecce7f9ba6e1c964e4ca8d) | CLI | 권한 있는 강의 영상·자막 수집 |
| [ollama](../vendor/ai-toolkit/ollama) | [ollama/ollama](https://github.com/ollama/ollama) | [0f111826dd](https://github.com/ollama/ollama/commit/0f111826dd6d09d6c69d2e8f937a48b567bd5d1d) | 앱·서버 | 로컬 AI 모델 실행 |
| [paperclip](../vendor/ai-toolkit/paperclip) | [paperclipai/paperclip](https://github.com/paperclipai/paperclip) | [6e340a3f96](https://github.com/paperclipai/paperclip/commit/6e340a3f962c60e2723c780389db878ce7ff74c7) | 서버·CLI | 연구·제작 업무 관리 |
| [stirling-pdf](../vendor/ai-toolkit/stirling-pdf) | [Stirling-Tools/Stirling-PDF](https://github.com/Stirling-Tools/Stirling-PDF) | [e37cc9c544](https://github.com/Stirling-Tools/Stirling-PDF/commit/e37cc9c54475a7926102a03e64f57d37e0875b3e) | 앱·서버 | PDF 편집·OCR |
| [openmontage](../vendor/ai-toolkit/openmontage) | [OpenMontageInc/OpenMontage](https://github.com/OpenMontageInc/OpenMontage) | [ba0f204eab](https://github.com/OpenMontageInc/OpenMontage/commit/ba0f204eabf9e9e7ecbc7ad2f14a0c4988e39745) | 제작 프로젝트 | 영상 기획·편집·렌더링 |
| [humanizer](../vendor/ai-toolkit/humanizer) | [blader/humanizer](https://github.com/blader/humanizer) | [a32f244073](https://github.com/blader/humanizer/commit/a32f24407364c74c812b43c15926d638bee1e072) | 스킬 | 문체 개선 |
| [upscayl](../vendor/ai-toolkit/upscayl) | [upscayl/upscayl](https://github.com/upscayl/upscayl) | [a00d55fee9](https://github.com/upscayl/upscayl/commit/a00d55fee90e0f9435d5eaa86e76700df8199af8) | 데스크톱 앱 | 이미지 확대 |
| [handy](../vendor/ai-toolkit/handy) | [cjpais/Handy](https://github.com/cjpais/Handy) | [e95d488805](https://github.com/cjpais/Handy/commit/e95d488805ed95268f5f0e7482b806c4d9851d51) | 데스크톱 앱 | 오프라인 음성 입력 |
| [chatterbox](../vendor/ai-toolkit/chatterbox) | [resemble-ai/chatterbox](https://github.com/resemble-ai/chatterbox) | [ab55923c27](https://github.com/resemble-ai/chatterbox/commit/ab55923c27757c90cfcc407baa57dc25a7d25217) | Python 라이브러리 | 동의 기반 음성 합성 (유지보수 종료) |

| [liteparse](../vendor/ai-toolkit/liteparse) | [run-llama/liteparse](https://github.com/run-llama/liteparse) | [0c42cb4c65](https://github.com/run-llama/liteparse/commit/0c42cb4c658aecc11ebc3070478702cc1d4779c7) | CLI·Python | 로컬 OCR, Markdown·JSON·표 구조 추출 |

## 원본 받기

```bash
git clone https://github.com/dydrl2001-source/my-skills.git
cd my-skills
git submodule update --init -- vendor/ai-toolkit/*
```

이미 내려받은 저장소에서는 마지막 명령만 실행한다. 원본 업데이트는 검토한 뒤 별도 커밋으로 기록한다.

## 설치 (환경별 선택)

- Superpowers: Codex/Claude Code 공식 플러그인 마켓의 Superpowers를 사용한다. 기존 설치가 있다면 중복 설치하지 않는다.
- Humanizer: 원본 SKILL.md, LICENSE, agents/openai.yaml을 지원 에이전트의 개인 스킬 디렉터리로 가져온다. 기존 humanizer-kr, k-humanizer와 병용하되 한국어 원문·논증 보존을 우선한다.
- yt-dlp: 별도 Python 가상환경에서 `python -m pip install yt-dlp` 후 `yt-dlp --version`. FFmpeg가 필요할 수 있다. 다운로드 권한이 있는 자료만 처리한다.
- OpenMontage: 서브모듈 디렉터리에서 공식 README의 `make setup`을 따른다. Python, Node.js, FFmpeg 필요. API 키, 모델 파일 및 렌더링 자원은 별도이며 외부 유료 호출 전 승인받는다.
- Paperclip: Node.js 24.11+에서 공식 npm 패키지 `npm install paperclipai` 또는 소스의 README를 따른다. 실제 업무 에이전트와 모델 연결은 별도 설정하며 기본적으로 로컬에 바인딩한다. 민감한 교적·기도·상담 데이터는 자동 입력하지 않는다.
- Stirling-PDF: [공식 릴리스](https://github.com/Stirling-Tools/Stirling-PDF/releases)에서 데스크톱 앱 또는 서버 JAR 선택. 자체 서버는 Java와 운영 환경 필요. 핵심 외 추가 서비스에는 별도 조건이 있을 수 있다.
- Ollama: [릴리스](https://github.com/ollama/ollama/releases)에서 OS별 앱 또는 Linux 바이너리 선택. 모델 다운로드 용량과 메모리를 먼저 확인한다.
- Handy: [릴리스](https://github.com/cjpais/Handy/releases)에서 운영체제별 설치 파일을 선택한다. 마이크와 접근성 권한은 사용자 설정 필요.
- Upscayl: [릴리스](https://github.com/upscayl/upscayl/releases)에서 데스크톱 설치 파일 선택. 호환 GPU와 그래픽 환경이 필요하다.
- Chatterbox: 공식 유지보수가 종료됨. 격리 환경에서만 검토하며, 음성 당사자의 명시적 동의를 받은 합성에만 사용한다. `pip install chatterbox-tts`는 딥러닝 런타임과 모델 다운로드를 요구한다.

- LiteParse: [OCRia-nano 설치·실습 안내](LITEPARSE_OCR.md) 참조. 독립 Python 가상환경에서 실행한다.

## 적용

연구 교재: 이용 가능한 강의 영상 → yt-dlp → 전사·원전 대조 → Stirling-PDF → 한국어 문체 편집 → 검수.
선교 영상: OpenMontage와 Remotion의 제작 파이프라인 → Upscayl 이미지 개선 → 승인된 음성·영상 소스 → 최종 품질 검수.
Paperclip은 작업 분배 및 기록에 이용하고, 모델·API 비용과 외부 공개는 사람의 검토를 거친다. 


## 2026-12-03 클라우드 설치 및 검증 기록

Linux x86-64 개발 실행 환경에서 10개 원본을 각각 clone하고, 위 10개 고정 커밋이 원격 master의 gitlink에 존재함을 확인했다. 패키지 릴리스와 고정 소스 커밋은 서로 다른 버전일 수 있다.

| 도구 | 실제 설치 및 검증 결과 | 남은 조건 |
|---|---|---|
| Superpowers | 기존 공식 플러그인 7.0.1 사용 가능 확인 | 중복 설치 없음 |
| Humanizer | 공식 4.0.0 스킬을 개인 Skills에 설치, 검증 통과 | 한국어 전문 스킬 병용 |
| yt-dlp | 격리 환경 2026.11.23 CLI 버전 확인 | 권한 있는 영상에만 사용 |
| OpenMontage | 공식 make setup 완료, 도구 레지스트리·Python import·Remotion 4.0.484 버전 확인; HyperFrames 0.10.10 탐지 | 제작용 API 연결·실제 영상 렌더 별도 |
| Ollama | Linux 0.40.19 실행 및 로컬 API /api/version, /api/tags 확인 | 모델 파일 미설치 |
| Stirling-PDF | 서버 JAR 3.5.0, Java 25.0.5.1 별도 설치; 상태 UP 확인 | 일부 선택형 PDF 기능은 외부 의존성 필요 |
| Paperclip | 공식 관리형 npm 2026.1202.0 설치; doctor 15개 통과 | 로컬 서버의 HTTP 응답은 제한시간 안에 확인하지 못함; 모델 및 에이전트 미연결 |
| Handy | Linux AppImage 0.10.2 다운로드, 실행 파일 형식과 AppImage 런타임 확인 | GUI, 마이크 및 실제 음성 입력은 Mac/데스크톱에서 검증 |
| Upscayl | Linux AppImage 2.15.0 다운로드, 실행 파일 형식과 AppImage 런타임 확인 | GPU·GUI 환경에서 실제 이미지 확대 검증 |
| Chatterbox | 0.1.7 격리 환경, PyTorch 2.6.0 CPU, TTS 클래스 import 확인 | 모델 미설치, 서비스 종료된 연구용 소스이므로 실제 사용은 신중히 검토 |

실행 환경의 설치는 세션에 한정될 수 있다. 개인 스킬 설치 및 원격 서브모듈과 달리 다른 Mac이나 클라우드 세션에 바이너리가 자동 복제되지는 않는다. 서버는 테스트 동안에만 loopback에서 동작시키며 외부 서비스에 연결하거나 모델을 다운로드하지 않았다. 설치 파일·API 키·사용자 문서·개인 데이터는 원격 저장소에 올리지 않는다.
