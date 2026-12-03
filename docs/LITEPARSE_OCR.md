# LiteParse + OCRia-nano-1: 원전 OCR 도구

## 공식 출처

- [LiteParse](https://github.com/run-llama/liteparse), Apache-2.0 코드
- [OCRia-nano-1 모델 카드](https://huggingface.co/llamaindex/OCRia-nano-1), 수정 Open RAIL-M 모델 라이선스(코드와 별도)
- [python-v2.21.5 태그](https://github.com/run-llama/liteparse/tree/python-v2.21.5), 커밋 `0c42cb4c658aecc11ebc3070478702cc1d4779c7`
- [소개 영상](https://www.instagram.com/reel/DgcZGKZN_J9/)

모델과 런타임은 공식 설치 명령으로 내려받는다. 저장소에는 원본 gitlink, 설치 스크립트 및 검증 안내만 저장한다. 사용자 원전, 가중치, 바이너리 등은 커밋하지 않는다. 모델 다운로드 전에 모델 라이선스 조건을 확인한다.

## 설치 (macOS / Linux)

```bash
bash scripts/install-liteparse.sh
```

스크립트는 별도 venv에 검증한 버전을 설치한다. 출력되는 경로의 `lit`을 사용한다. 기존 Python 환경은 수정하지 않는다.

Windows PowerShell (Python 3.10 이상):

```powershell
py -m venv "$HOME/.liteparse-venv"
& "$HOME/.liteparse-venv/Scripts/python.exe" -m pip install "liteparse==2.21.5"
& "$HOME/.liteparse-venv/Scripts/lit.exe" models pull ocria-nano
& "$HOME/.liteparse-venv/Scripts/lit.exe" models list
```

소스 확인: `git submodule update --init -- vendor/ai-toolkit/liteparse`.

## 원전 연구 실습

설치 경로의 lit 실행 파일이 PATH에 있거나 절대 경로로 호출하는 것을 전제로 한다.

```bash
lit parse scan.pdf --ocr-backend ocria-nano --format markdown --keep-headers-footers -o raw.md
lit parse scan.pdf --ocr-backend ocria-nano --format json --extract-blocks -o raw.json
```

원문 이미지와 텍스트 순서, 목차·절 번호, 각주, 인명, 숫자, 표의 행과 열을 대조한다. 원문 OCR 결과와 편집 결과를 분리한다. 판독 불능 문자는 추정하지 않고 표시한다. 오래된 한글 스캔·표의 기호나 병합 셀은 육안 대조 또는 다른 OCR 엔진으로 교차검증한다.

## 2026-12-03 검증

- Linux x86-64 / Python 3.12 / LiteParse 2.21.5 / OCRia-nano 1.0.0 / ONNX Runtime 1.31.1; 모델 목록 59.9 MB.
- 직접 제작한 영문 스캔 샘플 1페이지의 제목·본문·3×2 표 Markdown 변환 성공(약 0.37초).
- 한글 스캔 샘플 2페이지의 Markdown 및 구조 JSON 생성 성공(각각 약 0.91초, 0.65초). 한글 띄어쓰기와 일부 글자/숫자 오인식, 표 열 병합·기호 누락 관찰. 교정 및 표 검수 필수.
- 속도는 해당 클라우드 CPU의 단회 측정이며 일반적인 처리량을 보장하지 않는다. macOS/Windows 설치는 명령 안내이며 실행 검증은 Linux에 한정한다.
